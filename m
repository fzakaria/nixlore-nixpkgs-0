From: "Sw3d15h-F1s4" <Sw3d15h-F1s4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everforest-gtk-theme: 0-unstable-2025-10-15 -> 0-unstable-2025-10-23
Date: Sat, 27 Dec 2025 04:41:00 +0000
Message-ID: <474498.c3693667143@nixpkgs.nixlore.dev>
In-Reply-To: <474498@nixpkgs.nixlore.dev>
References: <474498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474498#issuecomment-3693667143
X-GitHub-Login: Sw3d15h-F1s4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Man I should look things up first huh... Just saw:
https://github.com/NixOS/nixpkgs/pull/332543
https://github.com/NixOS/nixpkgs/pull/332543
and some others addressing this issue. This can probably be ignored then.

But hey, for anyone who is using the theme *now* and wants to have it actually work, here's a quick example of what I did in home-manager to get it working. You can see a full example in my nixos config here: https://github.com/Sw3d15h-F1s4/nixos/blob/main/modules/home-manager/features/gtk-themes.nix

```nix
{ pkgs, ... }:
let everforest-pkg =
    pkgs.everforest-gtk-theme.overrideAttrs (oldAttrs: {
      installPhase = ''
      runHook preInstall
      mkdir -p "$out/share/"{themes,icons}
      cp -a icons/* "$out/share/icons/"
      bash themes/install.sh -d "$out/share/themes" -c dark -n Everforest
      runHook postInstall
      '';
      buildInputs = oldAttrs.buildInputs ++ [pkgs.sassc];
      dontFixup = true;
  });
in
{
  gtk = {
    enable = true;
    theme = {
      package = everforest-pkg;
      name = "Everforest-Dark";
    };
    iconTheme = {
      package = everforest-pkg;
      name = "Everforest-Dark";
    };
  };
}

```
