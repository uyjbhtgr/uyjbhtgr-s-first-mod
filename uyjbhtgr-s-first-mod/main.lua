--- STEAMODDED HEADER
--- MOD_NAME: happy birthday
--- MOD_ID: HAPPYBIRTHDAY
--- MOD_AUTHOR: [kiouky]
--- MOD_DESCRIPTION: a personnal project
--- PREFIX: xmpl
----------------------------------------------
------------MOD CODE -------------------------

SMODS.Atlas{
    key = 'mrrenardz', --atlas key
    path = 'Jokers.png', --atlas' path in (yourMod)/assets/1x or (yourMod)/assets/2x
    px = 71, --width of one card
    py = 95 -- height of one card
}
SMODS.Joker{
    key = 'mrrenardz', --joker key
        loc_txt = { -- local text
                name = 'mrrenardz',
                text = {
                    'When hand is played,',
                    'gives {X:mult,C:white}+#1# elo{}',
                    'i mean {X:mult,C:white}+#1# MULT{}'
                },
        
    },
    atlas = 'mrrenardz', --atlas' key
    rarity = 1, --rarity: 1 = Common, 2 = Uncommon, 3 = Rare, 4 = Legendary
    --soul_pos = { x = 0, y = 0 },
    cost = 9, --cost
    unlocked = true, --where it is unlocked or not: if true, 
    discovered = true, --whether or not it starts discovered
    blueprint_compat = true, --can it be blueprinted/brainstormed/other
    eternal_compat = true, --can it be eternal
    perishable_compat = true, --can it be perishable
    pos = {x = 0, y = 0}, --position in atlas, starts at 0, scales by the atlas' card size (px and py): {x = 1, y = 0} would mean the sprite is 71 pixels to the right
    config = { 
      extra = {
        mult = 1804 --configurable value
      }
    },
    loc_vars = function(self, info_queue, center)
    if not center then 
        return {vars = {}} 
    end
    return {vars = {center.ability.extra.mult}} --#1# is replaced with card.ability.extra.Xmult
    end,
    check_for_unlock = function(self, args)
        if args.type == '6 7' then --not a real type, just a joke
            unlock_card(self)
        end
        unlock_card(self) --unlocks the card if it isnt unlocked
    end,
    calculate = function(self,card,context)
        if context.joker_main then
            return {
                card = card,
                mult = card.ability.extra.mult,
                message = '{C:white}{X:mult}+' .. card.ability.extra.mult .. ' MULT{}',
                colour = G.C.MULT
            }
        end
    end
}
-- =======================
-- BLOBFISH
-- =======================
-- =======================
-- BLOBFISH
-- =======================
SMODS.Atlas{
    key = 'blobfish',
    path = 'Jokers.png',
    px = 71,
    py = 95
}

SMODS.Joker{
    key = 'blobfish',
    loc_txt = {
        name = 'Blobfish',
        text = {'Does absolutely nothing.'},
    },
    atlas = 'blobfish',
    rarity = 1,
    cost = 0,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 3, y = 0},
    config = {},
}

-- =======================
-- MACHIN
-- =======================
SMODS.Atlas{
    key = 'machin', --atlas key
    path = 'Jokers.png', --atlas' path in (yourMod)/assets/1x or (yourMod)/assets/2x
    px = 71, --width of one card
    py = 95 -- height of one card
}
SMODS.Joker{
    key = 'machin', --joker key
        loc_txt = { -- local text
                name = 'MacHin',
                text = {
                    'When hand is played,',
                    'gives {X:chips,C:white}+#1# mercysgame{}',
                    'i mean {X:chips,C:white}+#1# chips{}'
                },
        
    },
    atlas = 'machin', --atlas' key
    rarity = 1, --rarity: 1 = Common, 2 = Uncommon, 3 = Rare, 4 = Legendary
    --soul_pos = { x = 0, y = 0 },
    cost = 9, --cost
    unlocked = true, --where it is unlocked or not: if true, 
    discovered = true, --whether or not it starts discovered
    blueprint_compat = true, --can it be blueprinted/brainstormed/other
    eternal_compat = true, --can it be eternal
    perishable_compat = true, --can it be perishable
    pos = {x = 1, y = 0}, --position in atlas, starts at 0, scales by the atlas' card size (px and py): {x = 1, y = 0} would mean the sprite is 71 pixels to the right
    config = { 
      extra = {
        chips = 1850 --configurable value
      }
    },
    loc_vars = function(self, info_queue, center)
    if not center then 
        return {vars = {}} 
    end
    return {vars = {center.ability.extra.chips}} --#1# is replaced with card.ability.extra.Xchips
    end,
    check_for_unlock = function(self, args)
        if args.type == '6 7' then --not a real type, just a joke
            unlock_card(self)
        end
        unlock_card(self) --unlocks the card if it isnt unlocked
    end,
    calculate = function(self,card,context)
        if context.joker_main then
            return {
                card = card,
                chips = card.ability.extra.chips,
                message = '{C:white}{X:chips}+' .. card.ability.extra.chips .. ' chips{}',
                colour = G.C.chips
            }
        end
    end
}


SMODS.Atlas{
    key = 'Vignes', --atlas key
    path = 'Jokers.png', --atlas' path in (yourMod)/assets/1x or (yourMod)/assets/2x
    px = 71, --width of one card
    py = 95 -- height of one card
}
SMODS.Joker{
    key = 'Vignes',
    loc_txt = {
        name = 'Vignes',
        text = {
            'gain {C:money}2609${} at end of round',
        },
    },
    atlas = 'Vignes',
    rarity = 4,
    cost = 99,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    pos = {x = 2, y = 0},
    config = {},
    loc_vars = function(self,info_queue,center)
        
        return {vars = {}}
    end,
    calculate = function(self,card,context)
        if context.joker_main then
            calc_dollar_bonus = function(self,card)
                return 2609
            end
        end
    end
}    


----------------------------------------------
------------MOD CODE END----------------------