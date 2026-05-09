From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Sat, 09 May 2026 17:49:54 +0000
Message-ID: <517899.rc3213568996@nixpkgs.nixlore.dev>
In-Reply-To: <517899.rc3212629881@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev> <517899.rc3212629881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#discussion_r3213568996
X-GitHub-Login: alexfmpe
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

> it must have been backported

Indeed. The current next-to-last linked merge request in
https://gitlab.haskell.org/ghc/ghc/-/commit/78ad81ecef846f73fee0f6c1a86cd6f19aa29b21
is 
https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13841

Shouldn't we do `lib.versionOlder version "9.10" && lib.versionOlder version "9.6.8"` regardless of whether a 9.6.8 is currently planned?
