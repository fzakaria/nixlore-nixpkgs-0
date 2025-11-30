From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.buildRustPackage: Pass `env.RUSTFLAGS` only when specified or needed to fix builds
Date: Sun, 30 Nov 2025 14:48:51 +0000
Message-ID: <464707.rc2573809286@nixpkgs.nixlore.dev>
In-Reply-To: <464707.rc2571529393@nixpkgs.nixlore.dev>
References: <464707@nixpkgs.nixlore.dev> <464707.rc2571529393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464707#discussion_r2573809286
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -89,17 +89,20 @@ lib.extendMkDerivation {
> [...]
> +        {
> +          PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
> +          RUST_LOG = logLevel;
> +          # Prevent shadowing *_RUSTFLAGS environment variables
> +          ${if args ? RUSTFLAGS || isDarwinDebug then "RUSTFLAGS" else null} =
> +            lib.optionalString isDarwinDebug "-C split-debuginfo=packed "
> +            # Workaround the existing RUSTFLAGS specified as a list.
> +            + interpolateString (args.RUSTFLAGS or "");

I'm leaning toward addressing the simplification in a subsequent PR, as such change could introduce new incompatibility. (The existing change is a partial revert )

Would it be okay if we merge and backport this fix as-is?
