From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: fix loongarch64-linux build
Date: Sun, 29 Nov 2026 12:57:10 +0000
Message-ID: <591044.rc4731469738@nixpkgs.nixlore.dev>
In-Reply-To: <591044.rc4716836509@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev> <591044.rc4716836509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044#discussion_r4731469738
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

> I'm not sure what the alternative could be, given that there is no known workaround for the issue other than this one.

For example, it could be possible to use GHC 9.10 as the default on loongarch64, if it's mostly about making pandoc build.

> It might be possible to build the default variant

Even if the best way forward is to build 9.12 with the quick flavour for loongarch64 for now, at the *minimum*, we should expose something like `flavour ? "release"` or `baseFlavour ? "release"`, and not `enableQuickFlavour`.
