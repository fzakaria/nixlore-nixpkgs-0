From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Discord's move from Electron to Rust
Date: Wed, 04 Nov 2026 23:33:06 +0000
Message-ID: <583381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583381
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening this as a heads up about "Discord Phoenix". It's not available yet (as of writing), but I wanted to flag it early so this is on maintainers' radar rather than a surprise when it lands

Discord's CTO and co-founder, Stanislav Vishnevskiy, has now confirmed that the desktop client will be moving from Electron to Rust with GPUI ([account free mirror](https://teapawt.net/svishnevskiy/status/2118081920194203799), [Twitter](https://x.com/svishnevskiy/status/2118081920194203799)) ([screenshot in the post](https://pbs.twimg.com/media/HWTt_8BaIAAeM1m.png?name=orig))

This is a pretty big change for [Vencord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vencord/package.nix), [Equicord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equicord/package.nix), [OpenASAR](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openasar/package.nix), and [Moonlight](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/moonlight/package.nix). Their Electron injection and ASAR replacements won't carry over to Phoenix. The same goes for BetterDiscord tooling ([installer](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscord-installer/package.nix), [betterdiscordctl](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscordctl/package.nix)) and CSS injection through [discocss](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discocss/package.nix)

[Vesktop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/package.nix), [Equibop](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equibop/package.nix), [Legcord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/legcord/package.nix), [Goofcord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/goofcord/package.nix), and [WebCord](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord/package.nix) run their own Electron apps. [Dorion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/do/dorion/package.nix) uses Tauri instead. They _should_ remain largely unaffected by the desktop rewrite, as long as the web client and the APIs they rely on stay compatible

I'd suggest keeping the current client under [`discord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord/package.nix) and adding the new one as `discord-phoenix` (or `discord-rs`), for when the new client is released to the public

I've put the related packages and maintainers below

Related packages and maintainers
- [`discord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord/package.nix), [`discord-ptb`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-ptb/package.nix), [`discord-canary`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-canary/package.nix), [`discord-development`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discord-development/package.nix): @Artturin @4evy @Infinidoge @jopejoe1 @Scrumplex @sophiebsw
- [`openasar`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/op/openasar/package.nix): @Scrumplex @jopejoe1
- [`vencord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vencord/package.nix), [`vencord-web-extension`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6438): @4evy @Gliczy @NotAShelf @Scrumplex @ryand56
- [`equicord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equicord/package.nix): @NotAShelf
- [`moonlight`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/mo/moonlight/package.nix): @isabelroses
- [`discocss`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/di/discocss/package.nix): @mlvzk
- [`betterdiscord-installer`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscord-installer/package.nix): @chillcicada
- [`betterdiscordctl`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/betterdiscordctl/package.nix): no listed maintainer
- [`vesktop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ve/vesktop/package.nix): @getchoo @Scrumplex @vgskye @pluiedev
- [`equibop`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/eq/equibop/package.nix): @NotAShelf @Rexcrazy804 @PerchunPak
- [`legcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/le/legcord/package.nix): @wrmilling @water-sucks @nyabinary
- [`goofcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/go/goofcord/package.nix): @nyabinary @MiniHarinn @Babakinha
- [`webcord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord/package.nix): @eclairevoyant @huantianad @NotAShelf
- [`webcord-vencord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/we/webcord-vencord/package.nix): @FlafyDev @NotAShelf
- [`dorion`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/do/dorion/package.nix): @nyabinary @Aleksanaa @griffi-gh @getchoo
- [`shelter`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sh/shelter/package.nix): @bandithedoge
- [`catppuccin-discord`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ca/catppuccin-discord/package.nix): @NotAShelf

Sorry for all the pings!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/583381
