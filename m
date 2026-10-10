From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Sat, 10 Oct 2026 10:24:37 +0000
Message-ID: <571984.rc4237307275@nixpkgs.nixlore.dev>
In-Reply-To: <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev> <571984.patch.fc6fcb09e782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#discussion_r4237307275
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
> @@ -40,7 +52,25 @@ in
> [...]
> +    (addToBuildInputs pkgs.libxcrypt old)
> +    # When cross-compiling, the build script cannot probe which hash types
> +    # crypt() supports, so the egg provides all of them. It says so using pp
> +    # without importing it, unless the hash types are forced, which naming none
> +    # of them does without changing that.
> +    // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
> +      env = old.env // {
> +        FORCE_CRYPT_HASHTYPES = "none";

This is standing out to me. That comment above reads to me like it is picking what it supports at build time from the capabilities of the build machine. Is that true? That would be an impurity.

If yes, then we should force this for all builds regardless of cross-compilation.
