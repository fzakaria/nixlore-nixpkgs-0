From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix pkgsStatic itemize test failure
Date: Fri, 03 Jul 2026 00:29:33 +0000
Message-ID: <537498.rc3516768198@nixpkgs.nixlore.dev>
In-Reply-To: <537498.patch.c1f215aff8fd@nixpkgs.nixlore.dev>
References: <537498@nixpkgs.nixlore.dev> <537498.patch.c1f215aff8fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537498#discussion_r3516768198
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -48,6 +48,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # cross-compiling (e.g. pkgsStatic) because it cannot run the probe.
> +  # That leaves hardlink_symlinks false while itemize still reports identical
> +  # --copy-dest/--link-dest symlinks with blank attribute flags, so
> +  # testsuite/itemize.test fails (https://github.com/NixOS/nixpkgs/issues/537437).
> +  preConfigure =
> +    lib.optionalString (stdenv.hostPlatform.isLinux && stdenv.hostPlatform != stdenv.buildPlatform)
> +      ''
> +        export rsync_cv_can_hardlink_symlink=yes

Can you instead provide this as a conditional configureFlag? That'll avoid rebuilds for unaffected platforms. For example:

https://github.com/NixOS/nixpkgs/blob/9778ed56742b4080a2cbe033c0ba2ad1732a6ce3/pkgs/by-name/ap/apr/package.nix#L38-L42
