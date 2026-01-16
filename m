From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [release-25.05] treewide: fix rec-set-dynamic-attrs
Date: Fri, 16 Jan 2026 20:37:17 +0000
Message-ID: <480803.rc2699898667@nixpkgs.nixlore.dev>
In-Reply-To: <480803.patch.81f6acaab36b@nixpkgs.nixlore.dev>
References: <480803@nixpkgs.nixlore.dev> <480803.patch.81f6acaab36b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480803#discussion_r2699898667
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.6.5-binary.nix b/pkgs/development/compilers/ghc/8.6.5-binary.nix
> @@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
>  
>    # Cannot patchelf beforehand due to relative RPATHs that anticipate
>    # the final install location/
> -  ${libEnvVar} = libPath;
> +  env.${libEnvVar} = libPath;

The only difference between the commit in master and 25.11 vs this one is this line. I took the fix from a recent commit.

https://github.com/NixOS/nixpkgs/blob/a0ea0a6910eb128cc6cb9fb8be96be4faa0c7e47/pkgs/development/compilers/ghc/9.8.4-binary.nix#L235
