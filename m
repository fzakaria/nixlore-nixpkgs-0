From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Sun, 10 May 2026 04:11:35 +0000
Message-ID: <517899.rc3214290602@nixpkgs.nixlore.dev>
In-Reply-To: <517899.rc3212629881@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev> <517899.rc3212629881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#discussion_r3214290602
X-GitHub-Login: kirillrdy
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

done, but i just used `lib.versionOlder version "9.6.7"`
