From: "ttimasdf" <ttimasdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpsoffice-cn: WPS Spreadsheet (et) / Presentation (wpp) / PDF (wpspdf) cannot launch
Date: Wed, 12 Nov 2025 03:25:57 +0000
Message-ID: <459415.c3519725711@nixpkgs.nixlore.dev>
In-Reply-To: <459415@nixpkgs.nixlore.dev>
References: <459415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459415#issuecomment-3519725711
X-GitHub-Login: ttimasdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@chillcicada 

This issue doesn't seem to be related to D-Bus, however.

I updated `nixpkgs` to b6a8526db03f735b89dd5ff348f53f752e7ddc8e, and the issue still persists.

After downgrading the WPS package to `12.1.0.17900` from `nixos-25.05`, all executables can be launched without issues.

Currently, I have a package overlay to wrap the executable to set Fcitx environment variables. I've included it below for reference, but according to my tests, this issue exists even without this overlay, with vanilla WPS `12.1.2.22571`.

```nix
{ flake, lib, ... }:

final: prev:
let
  nixpkgs-stable = import flake.inputs.nixpkgs-stable {
    system = prev.system;
    config.allowUnfree = true;
  };
in
{
  # Fix wpsoffice-cn with fcitx input method
  # workaround: https://wszqkzqk.github.io/2024/03/09/WPS-Fcitx5/
  # package version: 12.1.0.17900 from nixos-25.05 https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/by-name/wp/wpsoffice-cn/package.nix
  # installPhase: https://github.com/NixOS/nixpkgs/blob/e643668fd71b949c53f8626614b21ff71a07379d/pkgs/by-name/wp/wpsoffice-cn/package.nix#L108-L127
  wpsoffice-cn-fixup = nixpkgs-stable.wpsoffice-cn.overrideAttrs (oldAttrs: {
    nativeBuildInputs = (oldAttrs.nativeBuildInputs or []) ++ [ prev.makeWrapper ];
    postFixup = ''
      # Wrap WPS Office executables with fcitx environment variables
      for prog in $out/bin/wps $out/bin/wpp $out/bin/et $out/bin/wpspdf; do
        if [ -f "$prog" ]; then
          wrapProgram "$prog" \
            --set GTK_IM_MODULE fcitx \
            --set QT_IM_MODULE fcitx \
            --set XMODIFIERS "@im=fcitx"
        fi
      done
    '';
  });
}
```
