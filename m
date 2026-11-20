From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmlint: fix build on aarch64-linux
Date: Fri, 20 Nov 2026 19:43:34 +0000
Message-ID: <590660.rc4646906215@nixpkgs.nixlore.dev>
In-Reply-To: <590660.patch.991dba4f3951@nixpkgs.nixlore.dev>
References: <590660@nixpkgs.nixlore.dev> <590660.patch.991dba4f3951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590660#discussion_r4646906215
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rm/rmlint/package.nix b/pkgs/by-name/rm/rmlint/package.nix
> @@ -67,6 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
>      elfutils
>    ];
>  
> +  # gcc false positive in the vendored blake3 on aarch64, upstream builds with -Werror
> +  env.NIX_CFLAGS_COMPILE = toString [

we should make it conditional stdenv.cc.isGNU && stdenv.hostPlatform.isAarch64
