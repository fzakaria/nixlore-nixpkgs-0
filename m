From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: fix loongarch64-linux build
Date: Fri, 27 Nov 2026 20:03:11 +0000
Message-ID: <591044.rc4723251558@nixpkgs.nixlore.dev>
In-Reply-To: <591044.rc4716836509@nixpkgs.nixlore.dev>
References: <591044@nixpkgs.nixlore.dev> <591044.rc4716836509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591044#discussion_r4723251558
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

I'm not sure what the alternative could be, given that there is no known workaround for the issue other than this one.
