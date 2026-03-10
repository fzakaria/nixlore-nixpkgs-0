From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim 2026 roadmap
Date: Tue, 10 Mar 2026 23:51:14 +0000
Message-ID: <498672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498672
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim + nixpkgs seems to be an issue for (too) many. 
Part of it is because neovim and ecosystem itself are complex (lsp, treesitter), part of it is nixpkgs being confusing.
It has bugged me for years but I now have a bit of time to try address it. Of course everyone is welcome to help.

I hope we can address this in 2026, fixing features in 26.05 and fixing UX for 26.11: 

#  26.05: features
 
- [x] resubmit https://github.com/NixOS/nixpkgs/pull/487390 with https://github.com/NixOS/nixpkgs/pull/492159 merged -> https://github.com/NixOS/nixpkgs/pull/498687
- [x] deprecate `generateProviderRc` because `placeholder` is confusing see https://github.com/NixOS/nixpkgs/pull/495392
- [x] deprecate `makeNeovimConfig` by moving the package.path construction to the wrapper itself. It relies on impure neovim-unwrapped. -> https://github.com/NixOS/nixpkgs/pull/499573
- [x] use module system to deliver better error messages:
    - [x] https://github.com/NixOS/nixpkgs/pull/499097
- [x] support per-plugin lua config via https://github.com/NixOS/nixpkgs/pull/488793
	- should we do it the HM way with a generic "config" whose type can be fennel/teal/vim/lua https://github.com/nix-community/home-manager/blob/4aeef1941f862fe3a70d1b8264b4e289358c2325/modules/programs/neovim.nix#L249 ?
- [x] fix transitive dependencies https://github.com/NixOS/nixpkgs/issues/394939
    - [ ] so we can finally autobuild test environments https://github.com/NixOS/nixpkgs/issues/352742
    - [x] and have home-manager correctly load lua dependencies. which is the most important point for me
- [ ] move `set rtp packpath` from wrapping arguments to VIMINIT . Make it such that it works for HM as well.
    - this would be a new pattern but maybe we could guard the settings with `if vim.g.nixpkgs_modify_rtp` guards to let HM able to skip this. 


# 26.11:  UX

- [ ] doc: present the spirit of nixpkgs approach ? thin layer, checkout nixvim / nvf for full abstractions ?
- [ ] doc: showcase a chained configuration neovim.overrideAttrs(...).overrideAttrs().overrideAttrs  ?
- [ ] handle the transition from the legacy wrapper to wrapNeovimUnstable
    - legacyWrapper can accept several vim packages, wrapNeovimUnstable doesn't. Shall we keep supporting it ? makes interface a bit harder (a list of vim packages instead of our current "list of `plugins`" that creates a vim package) and haven't seen a usecase for it but if someone needs it, not sure how he would work around the limitation. We could keep the current wrapNeovimUnstable interface and add a `extraVimPackages` args for the 0.01% people that need it ?
- [ ] make `wrapNeovimUnstable` argument names more intuitive:
    -   `luaRcContent` -> `initLua`. Part of init.lua is going to be generated but is it worth encoding it in the name like `initLuaUser` at the cost of confusion I dont think so.
    -  `neovimRcContent` -> `initViml`. We always default to `init.lua` so initViml might not be the greatest name. We need to encode the language in the name though. legacy wrapper has `customRC`. Maybe `customViml` ?
- [ ] I dont see why we special case wayland with `lib.optionals finalAttrs.waylandSupport [ wl-clipboard ]` which adds more wrapping. Why `wl-clipboard` vs other solutions ? what if you are using X ? I would rather remove it as too opiniated.
- [ ] I dont like the `vimAlias` and `viAlias`. nvim is none of this and why would impersonating software be proposed in nixpkgs is not great IMO but it's probably unpopular/can nag lots of people for little gain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498672
