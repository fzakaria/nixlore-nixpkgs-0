From: "cootshk" <cootshk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lux-cli: 0.15.1 -> 0.17.0
Date: Fri, 29 Aug 2025 12:47:34 +0000
Message-ID: <438110.rc2310077662@nixpkgs.nixlore.dev>
In-Reply-To: <438110.rc2309317746@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev> <438110.rc2309317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110#discussion_r2310077662
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
> @@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    nativeBuildInputs = [
>      installShellFiles
>      makeWrapper
> +    perl

If I remove perl, lux-cli fails to build OpenSSL.
```
      Command 'perl' not found. Is perl installed?
      Command failed: cd "/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-800389aac554c853/out/openssl-build/build/src" && env -u CROSS_COMPILE AR="ar" CC="/nix/store/bcw9f6r9v2fm3kv7d15fcrya0mf34xds-gcc-wrapper-14.3.0/bin/cc" RANLIB="ranlib" "perl" "./Configure" "--prefix=/build/source/target/x86_64-unknown-linux-gnu/release/build/openssl-sys-800389aac554c853/out/openssl-build/install" "--openssldir=/usr/local/ssl" "no-shared" "no-module" "no-tests" "no-comp" "no-zlib" "no-zlib-dynamic" "--libdir=lib" "no-ssl3" "no-md2" "no-rc5" "no-weak-ssl-ciphers" "no-camellia" "no-idea" "no-seed" "linux-x86_64" "-O2" "-ffunction-sections" "-fdata-sections" "-fPIC" "-m64" "-fno-omit-frame-pointer"
```
