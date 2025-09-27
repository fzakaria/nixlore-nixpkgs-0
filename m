From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: fix LLVM builds
Date: Sat, 27 Sep 2025 11:12:49 +0000
Message-ID: <445833.rc2384077283@nixpkgs.nixlore.dev>
In-Reply-To: <445833.rc2376407685@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev> <445833.rc2376407685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833#discussion_r2384077283
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix b/pkgs/os-specific/bsd/netbsd/pkgs/compat/package.nix
> @@ -78,6 +79,9 @@ mkDerivation (
>          # GNU objcopy produces broken .a libs which won't link into dependers.
>          # Makefiles only invoke `$OBJCOPY -x/-X`, so cctools strip works here.
>          "OBJCOPY=${cctools}/bin/strip"
> +      ]
> +      ++ lib.optionals stdenv.hostPlatform.useLLVM [
> +        "OBJCOPY=${buildPackages.binutils}/bin/${stdenv.cc.bintools.targetPrefix}strip"

Ah, I see. Can you leave a comment saying LLVM strip doesn't work then?
