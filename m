From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: 3.4.4 -> 3.5.0
Date: Tue, 18 Aug 2026 22:15:12 +0000
Message-ID: <552582.rc3808381606@nixpkgs.nixlore.dev>
In-Reply-To: <552582.rc3808059064@nixpkgs.nixlore.dev>
References: <552582@nixpkgs.nixlore.dev> <552582.rc3808059064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552582#discussion_r3808381606
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
> @@ -105,13 +108,34 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        ]
> +        # This test assumes that every Linux libc provides glibc malloc stats.
> +        ++ lib.optional stdenv.hostPlatform.isMusl "misc-coverage"
> +        # These require a native compiler and dynamic interposition.
> +        ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
> +          "link-dest-symlink-enotsup"
> +          "partial-protected-regular-retry-linux"
> +        ]

Yes. `pkgsStatic.rsync` provides a concrete test of the conditional exclusion branch. It is an x86_64-glibc to x86_64-musl cross derivation with `buildPlatform != hostPlatform`, `canExecute = true`, and `doCheck = true`. On the current commit its log confirms that these two tests are excluded, and the suite completes with 225 passed and 108 skipped.

I also ran an exact A/B check: removing only these two exclusions results in 225 passed, 2 failed, and 108 skipped. The two failures are exactly `link-dest-symlink-enotsup` and `partial-protected-regular-retry-linux`, both raising `FileNotFoundError` because they invoke literal `cc`, which is absent from the cross check PATH.

The AArch64 result does not exercise this branch. In `pkgsCross.aarch64-multiplatform.rsync`, `canExecute = false` makes `doCheck = false`, so `checkPhase` is skipped.

_Assisted by pi coding agent / Mika (OpenAI gpt-5.6-sol)._
