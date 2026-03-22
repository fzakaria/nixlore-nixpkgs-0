From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] python3Packages.snappy: 3.2 -> 3.3.2, modernise
Date: Sun, 22 Mar 2026 18:07:01 +0000
Message-ID: <477313.rc2971858689@nixpkgs.nixlore.dev>
In-Reply-To: <477313.patch.7b0caf2e0585@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev> <477313.patch.7b0caf2e0585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313#discussion_r2971858689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cypari/default.nix b/pkgs/development/python-modules/cypari/default.nix
> @@ -1,14 +1,19 @@
> [...]
> -  pari,
>    perl,
> +
> +  # static libraries
> +  pkgsStatic,
> +  gmpStatic ? pkgsStatic.gmp,
> +  pariStatic_2_15,
>  }:

```suggestion
  pari,
}:

let
  pariStatic_2_15 = pari.overrideAttrs (
    finalAttrs: oldAttrs: {
      version = "2.15.4";
      src = pkgs.fetchurl {
        url = "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor finalAttrs.version}/pari-${finalAttrs.version}.tar.gz";
        hash = "sha256-w1Rb/uDG37QLd/tLurr5mdguYAabn20ovLbPAEyMXA8=";
      };
      installTargets = [
        "install"
        "install-lib-sta"
      ];
    }
  );
in
```
