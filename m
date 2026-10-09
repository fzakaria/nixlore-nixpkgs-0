From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Fri, 09 Oct 2026 11:41:04 +0000
Message-ID: <567657.rc4229704201@nixpkgs.nixlore.dev>
In-Reply-To: <567657.rc4120631861@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.rc4120631861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4229704201
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +      hash = "sha256-avJrs/uEvOp+Q1NNDYAQCACcoPKncXLeBil2K1/xAMo=";
> +    })
> +  ];
> +
> +  sourceRoot = "blt${majorMinor finalAttrs.version}";
> +
> +  patches = lib.lists.map (patch: "../debian/patches/${patch}") [
> +    # taken verbatim from https://sources.debian.org/src/blt/2.5.3%2Bdfsg-8/debian/patches/series

```bash
mapfile -t debianPatches < <(sed '/^#/d;s|^|../debian/patches/|' ../debian/patches/series)
concatTo patches debianPatches
```
Does the trick.
