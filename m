From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbsd.compat: fix LLVM builds
Date: Wed, 24 Sep 2025 16:55:17 +0000
Message-ID: <445833.rc2376431036@nixpkgs.nixlore.dev>
In-Reply-To: <445833.rc2376407685@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev> <445833.rc2376407685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833#discussion_r2376431036
X-GitHub-Login: MatthewCroughan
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

buildPackages.bintools doesn't work and produces the following:

```
--- md2.o ---
/nix/store/bpf1nk00iz2dbam5x5gzhad3c9zql4m7-llvm-binutils-19.1.7/bin/aarch64-unknown-linux-musl-strip: error: 'md2.o': not stripping symbol '.L.str.1' because it is named in a relocation
*** [md2.o] Error code 1
```
