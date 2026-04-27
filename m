From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: font selection menu in krita text tool menu not working
Date: Mon, 27 Apr 2026 18:49:17 +0000
Message-ID: <513984.c4329614953@nixpkgs.nixlore.dev>
In-Reply-To: <513984@nixpkgs.nixlore.dev>
References: <513984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513984#issuecomment-4329614953
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This a known issue in krita 6 and the krita team have already fixed it, a patch release should be coming soon

You can get a appimage including the fix at https://cdn.kde.org/ci-builds/graphics/krita/master/linux/ , or build yourself using `nix run` or `nix build`

```nix
nix run --impure --expr '
  let
    pkgs = (builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable").legacyPackages.${builtins.currentSystem};
  in
    pkgs.krita.override (prev: {
      krita-unwrapped = prev.krita-unwrapped.overrideAttrs (old: {
        src = builtins.fetchGit {
          url = "https://invent.kde.org/graphics/krita.git";
          rev = "a76387e515e6b28ceaf7a965db81f6321f0ea8f3";
        };
        version = "a76387-git";
      });
    })
'
```
