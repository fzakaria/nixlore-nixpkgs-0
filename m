From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Fri, 28 Nov 2025 00:58:52 +0000
Message-ID: <465636.rc2570222368@nixpkgs.nixlore.dev>
In-Reply-To: <465636.rc2570210494@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev> <465636.rc2570210494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#discussion_r2570222368
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -6,39 +6,59 @@
> [...]
>    nativeBuildInputs = [
>      pkg-config
> +    makeWrapper
>    ];
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +  buildInputs = [
> +    squashfsTools

Yup, no need to have it at link-time:

```bash
ldd "/nix/store/5x2w70ih93j96ks5lq5m3shgwmaqv1gf-cargo-bundle-0.9.0/bin/.cargo-bundle-wrapped"
        linux-vdso.so.1 (0x00007fe5a7741000)
        libssl.so.3 => /nix/store/lycdkibz6z2awbpapmzzl2lmiv4iyrc9-openssl-3.6.0/lib/libssl.so.3 (0x00007fe5a6ae9000)
        libcrypto.so.3 => /nix/store/lycdkibz6z2awbpapmzzl2lmiv4iyrc9-openssl-3.6.0/lib/libcrypto.so.3 (0x00007fe5a6400000)
        libgcc_s.so.1 => /nix/store/fly29nz0gwiww48y76myy0mimv12wz5w-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007fe5a770b000)
        libm.so.6 => /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libm.so.6 (0x00007fe5a6318000)
        libc.so.6 => /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libc.so.6 (0x00007fe5a6000000)
        /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/ld-linux-x86-64.so.2 => /nix/store/daamdpmaz2vjvna55ccrc30qw3qb8h6d-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fe5a7743000)
        libdl.so.2 => /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libdl.so.2 (0x00007fe5a7704000)
        libpthread.so.0 => /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libpthread.so.0 (0x00007fe5a76ff000)
```
