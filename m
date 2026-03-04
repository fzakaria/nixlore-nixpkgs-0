From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib.mkPackageVariants: init; openssl: migrate to mkPackageVariants
Date: Wed, 04 Mar 2026 17:35:02 +0000
Message-ID: <496617.rc2885142216@nixpkgs.nixlore.dev>
In-Reply-To: <496617.rc2885117532@nixpkgs.nixlore.dev>
References: <496617@nixpkgs.nixlore.dev> <496617.rc2885117532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496617#discussion_r2885142216
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -1047,4 +1047,225 @@ rec {
> [...]
> +    }
> +
> +    # Result: default derivation (v2) with passthru.v1, passthru.v2
> +    # pkg.override { ... } flows through to the generic builder
> +    ```
> +    :::
> +  */
> +  mkPackageVariants =

I think "variants" is actually the better term here precisely because this utility handles more than just versions. In nixpkgs we already have plenty of non-version package variants — `cmakeMinimal`/`cmakeCurses`/`cmakeWithGui`, `gitFull`/`gitMinimal`/`gitSVN`, `curlFull`/`curlWithGnuTls`, `grub2_efi`/`grub2_xen`/`grub2_light`, etc. The openssl migration itself demonstrates this: `oqs` and `legacy` are feature variants (same version, different build config), not version variants.

Calling it `mkPackageVersionSet` would be too narrow — it would imply the utility only handles version differences, when it's designed to also handle configuration variants like these.

As for confusion with `allowVariants` — that controls nixpkgs-level variant *instances* (pkgsLLVM, pkgsCross, etc.), which are entirely different stdenvs/toolchains applied across the whole package set. `mkPackageVariants` manages variants *of a single package*. The scoping is different enough (`config.allowVariants` vs `lib.mkPackageVariants`) that I don't think they'd be confused in practice, but happy to hear other naming suggestions if this is still a concern.
