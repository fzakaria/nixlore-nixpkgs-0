From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] pkgs/desktops/xfce: move panel plugins to top-level
Date: Sat, 20 Dec 2025 06:28:49 +0000
Message-ID: <472595.c3677467001@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595#issuecomment-3677467001
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, it might take me some time to review this but this is on my roadmap. It looks like you also need to fix the aliases in `nixos/modules/services/x11/desktop-managers/xfce.nix` and in `nixos/tests/xfce.nix`.

```
nixos/modules/services/x11/desktop-managers/xfce.nix:156:        (if cfg.noDesktop then xfce.xfce4-volumed-pulse else xfce.xfce4-pulseaudio-plugin)
nixos/tests/xfce.nix:21:      environment.systemPackages = [ pkgs.xfce.xfce4-whiskermenu-plugin ];
```

> since `mkXfceDerivation` will make others a little less trivial to review all at once

I plan to remove `mkXfceDerivation` eventually since all Xfce packages are meson-only in 4.22 and there really are no Xfce specific bits involved in packaging that worth keeping `mkXfceDerivation` :shrug: I won't mind start working on it in the next few days.

> This is a tiny bit annoying because...

I am fine with any order as long as the PR author is fine with that...
