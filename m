From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: fix loongarch64-linux build
Date: Fri, 27 Nov 2026 07:46:32 +0000
Message-ID: <591044.rc4716836509@nixpkgs.nixlore.dev>
In-Reply-To: <591044.patch.d9300dd352d3@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev> <591044.patch.d9300dd352d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044#discussion_r4716836509
X-GitHub-Login: wolfgangwalther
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

I'm not a big fan of building with the quick flavor (which is supposed to be for development only, I believe) in the first place - but exposing this as a separate argument to the builder feels even more wrong.
