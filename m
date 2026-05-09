From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Sat, 09 May 2026 06:29:20 +0000
Message-ID: <517899.rc3212629881@nixpkgs.nixlore.dev>
In-Reply-To: <517899.patch.94fda3c5d0e9@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev> <517899.patch.94fda3c5d0e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#discussion_r3212629881
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -238,6 +238,16 @@
> [...]
> +          (stdenv.hostPlatform.isDarwin && lib.versionOlder version "9.10" && version != "9.6.7")
> +          [
> +            (fetchpatch {
> +              name = "ghc-fix-cxx-std-lib-linkage.patch";
> +              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/78ad81ecef846f73fee0f6c1a86cd6f19aa29b21.patch";
> +              hash = "sha256-uT6FtLvy4GL1x08PB7Synu74tPMalTgHKSyss8cnvfQ=";
> +            })
> +          ]

```suggestion
      # Fix C++ standard library detection when using a compiler that is
      # strict about CC vs CXX for linking. Backported from GHC 9.10.
      # https://gitlab.haskell.org/ghc/ghc/-/issues/23118
      ++
        lib.optionals
          (stdenv.hostPlatform.isDarwin && lib.versionOlder version "9.10" && version != "9.6.7")
          [
            (fetchpatch {
              name = "ghc-fix-cxx-std-lib-linkage.patch";
              url = "https://gitlab.haskell.org/ghc/ghc/-/commit/78ad81ecef846f73fee0f6c1a86cd6f19aa29b21.patch";
              hash = "sha256-uT6FtLvy4GL1x08PB7Synu74tPMalTgHKSyss8cnvfQ=";
            })
          ]
```

Maybe add the same comment we have in the other file?

It'd probably be good to say why we don't need it for 9.6.7, too. Is it already applied there or is there a different reason?
