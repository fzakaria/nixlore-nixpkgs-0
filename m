From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Thu, 25 Sep 2025 14:58:45 +0000
Message-ID: <444470.rc2379465240@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2378811764@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2378811764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2379465240
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/common/configure-flags.nix b/pkgs/development/compilers/gcc/common/configure-flags.nix
> @@ -286,6 +286,10 @@ let
>        # Workaround build failures like:
>        #   cc1: error: fp software completion requires '-mtrap-precision=i' [-Werror]
>        "--disable-werror"
> +    ]
> +    ++ lib.optionals targetPlatform.isCygwin [
> +      # conflicts with builtin SSP
> +      "--disable-libssp"

Got it.  Thanks
