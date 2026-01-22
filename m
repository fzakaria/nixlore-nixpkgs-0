From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Thu, 22 Jan 2026 04:56:55 +0000
Message-ID: <481833.rc2715303762@nixpkgs.nixlore.dev>
In-Reply-To: <481833.patch.fab4c00758c5@nixpkgs.nixlore.dev>
References: <481833@nixpkgs.nixlore.dev> <481833.patch.fab4c00758c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833#discussion_r2715303762
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
> @@ -164,6 +150,19 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail \
>          ${lib.escapeShellArg "\${prefix}/@CMAKE_INSTALL_INCLUDEDIR@"} \
>          '@CMAKE_INSTALL_FULL_INCLUDEDIR@'
> +  ''
> +  # Fix duplicate symbol errors on aarch64-linux caused by both
> +  # memcpy_aarch64 and memcpy_aarch64-use (same for memset) being linked
> +  # into libfolly.so. Add EXCLUDE_FROM_MONOLITH to -use variants.
> +  # https://github.com/facebook/folly/pull/2562

Thanks for sending this upstream. I don’t feel qualified to judge whether it’s the right patch, but it’s far from the most cursed thing we have in these packages :)
