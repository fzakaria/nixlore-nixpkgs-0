From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] signal-desktop: fix darwin build
Date: Tue, 17 Feb 2026 19:52:01 +0000
Message-ID: <438033.rc2818790995@nixpkgs.nixlore.dev>
In-Reply-To: <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
References: <438033@nixpkgs.nixlore.dev> <438033.patch.c1b73e154102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438033#discussion_r2818790995
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/signal-desktop/webrtc.nix b/pkgs/by-name/si/signal-desktop/webrtc.nix
> @@ -12,9 +13,20 @@
> [...]
>  }:
>  
>  let
> +  llvmCcAndBintools = symlinkJoin {
> +    name = "signal-webrtc-llvm-cc-and-bintools";
> +    paths = [
> +      buildPackages.rustc.llvmPackages.llvm
> +      buildPackages.rustc.llvmPackages.stdenv.cc

Why are we accessing llvm through `rustc`?
