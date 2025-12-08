From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfsprogs-plus: correct build inputs
Date: Mon, 08 Dec 2025 09:52:01 +0000
Message-ID: <468921.rc2597878775@nixpkgs.nixlore.dev>
In-Reply-To: <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
References: <468921@nixpkgs.nixlore.dev> <468921.patch.d524daa097fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468921#discussion_r2597878775
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntfsprogs-plus/package.nix b/pkgs/by-name/nt/ntfsprogs-plus/package.nix
> @@ -34,8 +35,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    gnutls
> +
> +    # We don't need GnuTLS despite the configure warning about its absence,
> +    # because ntfsdecrypt from ntfs-3g is not used in ntfsprogs-plus and is not built.
> +    # See: https://github.com/search?q=repo%3Antfsprogs-plus%2Fntfsprogs-plus%20gnutls&type=code
> +    # gnutls
>    ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [ libuuid ]

Is this ever used, or you are missing configure flags?

```
=> nix path-info ./results/ntfsprogs-plus-x86_64-linux -hS --recursive
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc                   197.1 KiB
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1                     2.0 MiB
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8                          2.3 MiB
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66                         31.3 MiB
/nix/store/mzl19fy0j4fl395z3pbkwxcmkxi1733v-util-linux-minimal-2.41.2-lib         33.2 MiB
/nix/store/z6mfs7lbb549n7lglxyqdzypyd4yk352-ntfsprogs-plus-1.0.0                  34.1 MiB

=> nix path-info ./results/ntfsprogs-plus.dev-x86_64-linux --recursive
/nix/store/2a3izq4hffdd9r9gb2w6q2ibdc86kss6-xgcc-14.3.0-libgcc
/nix/store/3rkccxj7vi0p2a0d48c4a4z2vv2cni88-libunistring-1.4.1
/nix/store/hxcmad417fd8ql9ylx96xpak7da06yiv-libidn2-2.3.8
/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66
/nix/store/mzl19fy0j4fl395z3pbkwxcmkxi1733v-util-linux-minimal-2.41.2-lib
/nix/store/z6mfs7lbb549n7lglxyqdzypyd4yk352-ntfsprogs-plus-1.0.0
/nix/store/6ivyvzqrqpwq5nrk8fyjy93m7gq4zfvr-ntfsprogs-plus-1.0.0-dev
```
