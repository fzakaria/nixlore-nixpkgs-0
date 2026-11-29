From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: fix loongarch64-linux build
Date: Sun, 29 Nov 2026 15:57:21 +0000
Message-ID: <591044.rc4732093479@nixpkgs.nixlore.dev>
In-Reply-To: <591044.rc4716836509@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev> <591044.rc4716836509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044#discussion_r4732093479
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -59,9 +59,16 @@
>    enableRelocatedStaticLibs ?
>      stdenv.targetPlatform != stdenv.hostPlatform && !stdenv.targetPlatform.isWindows,
>  
> +  # If enabled, use Hadrian's quick flavour.
> +  enableQuickFlavour ?

I've exposed `baseFlavour` for now. I think having different GHC versions per architecture would be a bad idea, it reminds me of the days when we had different GCC versions and that was a nightmare...
