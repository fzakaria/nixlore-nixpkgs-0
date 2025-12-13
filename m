From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writeShellApplication: add `runShellCheck` argument
Date: Sat, 13 Dec 2025 14:36:09 +0000
Message-ID: <470445.rc2616341771@nixpkgs.nixlore.dev>
In-Reply-To: <470445.patch.4abfe5e3cbcd@nixpkgs.nixlore.dev>
References: <470445@nixpkgs.nixlore.dev> <470445.patch.4abfe5e3cbcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470445#discussion_r2616341771
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -372,13 +378,15 @@ rec {
>            ];
>            # GHC (=> shellcheck) isn't supported on some platforms (such as risc-v)
>            # but we still want to use writeShellApplication on those platforms
> -          shellcheckCommand = lib.optionalString shellcheck-minimal.compiler.bootstrapAvailable ''
> -            # use shellcheck which does not include docs
> -            # pandoc takes long to build and documentation isn't needed for just running the cli

A huge amount of rebuilds is simply because I moved this comment from bash to nix
