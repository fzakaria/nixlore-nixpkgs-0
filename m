From: "pmarreck" <pmarreck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compiler-rt: fix MinGW atomic runtime bootstrap
Date: Sun, 23 Aug 2026 17:44:43 +0000
Message-ID: <539430.rc3839164271@nixpkgs.nixlore.dev>
In-Reply-To: <539430.rc3836332792@nixpkgs.nixlore.dev>
References: <539430@nixpkgs.nixlore.dev> <539430.rc3836332792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539430#discussion_r3839164271
X-GitHub-Login: pmarreck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/compiler-rt/default.nix b/pkgs/development/compilers/llvm/common/compiler-rt/default.nix
> @@ -291,11 +292,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +          + lib.optionalString stdenv.hostPlatform.isMinGW "_dynamic"
> +          + "-*${sharedLibrary}";
> +      in
> +      if stdenv.hostPlatform.isMinGW then
> +        ''
> +          ln -s $out/lib/*/${atomicLibrary}.a $out/lib/libatomic${sharedLibrary}.a
> +          mkdir -p $out/bin
> +          ln -s $out/lib/*/${atomicLibrary} $out/bin/

Done in `6f54860cdc59`. The platform branch is gone; the only varying values are the optional `.a` suffix and runtime directory. This reduces the refactor by six lines while preserving the DLL/import-library layout. Both ARM64 UCRT builds, the old/new symlink comparison, and CI pass.
