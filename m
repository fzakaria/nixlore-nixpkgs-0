From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: apply #4201 for regression in `script` and update patches
Date: Mon, 20 Apr 2026 00:16:42 +0000
Message-ID: <509485.rc3107743677@nixpkgs.nixlore.dev>
In-Reply-To: <509485.rc3075781548@nixpkgs.nixlore.dev>
References: <509485@nixpkgs.nixlore.dev> <509485.rc3075781548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509485#discussion_r3107743677
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -58,11 +58,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # Fix compile of 2.42+ on Darwin.
>      # https://lore.kernel.org/util-linux/CAEUYr6ZjVX1bd-xcBGtFN_ZYwQnXDYsw7d1-7sTpF2BbgfrR+g@mail.gmail.com/T/#u
> -    ./include-correct-struct-statfs-header.patch
> +    # Different fix than originally proposed; we just don't compile that file on Darwin now and the previous patch was able to be reverted.
> +    # See: https://github.com/util-linux/util-linux/commit/6ccf20d2fd8e45eed70bd1b915c0d16f646bf133
> +    (fetchurl {
> +      name = "pidfd-utils-linux-only.patch";
> +      url = "https://github.com/util-linux/util-linux/commit/afdade4a3d8e4e6070343c5576470c575719b81f.patch";

BTW, also tried overriding `fetchpatch2` for util-linuxMinimal to use `fetchurlBoot` in all-packages.nix and that won't work because it overrides a `postFetch` to call out to `patchutils`. We'd basically need a `fetchpatchBoot`
