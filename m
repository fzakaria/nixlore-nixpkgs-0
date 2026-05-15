From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: fix build for < 9.10 on darwin
Date: Fri, 15 May 2026 01:58:52 +0000
Message-ID: <517899.rc3245340475@nixpkgs.nixlore.dev>
In-Reply-To: <517899.rc3214486781@nixpkgs.nixlore.dev>
References: <517899@nixpkgs.nixlore.dev> <517899.rc3214486781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517899#discussion_r3245340475
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -238,6 +238,17 @@
>            hash = "sha256-L3FQvcm9QB59BOiR2g5/HACAufIG08HiT53EIOjj64g=";
>          })
>        ]
> +      # fix C++ standard library detection when using a compiler that is
> +      # strict about CC vs CXX for linking. backported from GHC 9.10.
> +      # https://gitlab.haskell.org/ghc/ghc/-/issues/23118
> +      # this is already included in GHC 9.6.7.
> +      ++ lib.optionals (stdenv.hostPlatform.isDarwin && lib.versionOlder version "9.6.7") [

yes you right, that patch was originally pulled in to fix 9.4, but "CFLAGS=-std=gnu17" is enough to fix them all I've dropped patch
