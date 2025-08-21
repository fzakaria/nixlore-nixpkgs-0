From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Thu, 21 Aug 2025 13:43:54 +0000
Message-ID: <435278.rc2291119051@nixpkgs.nixlore.dev>
In-Reply-To: <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev> <435278.patch.cdb722fa01b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#discussion_r2291119051
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -77,11 +84,19 @@ lib.extendMkDerivation {
> [...]
> +        PKG_CONFIG_ALLOW_CROSS = if stdenv.buildPlatform != stdenv.hostPlatform then 1 else 0;
> +        RUST_LOG = logLevel;
> +        RUSTFLAGS =
> +          lib.optionalString (
> +            stdenv.hostPlatform.isDarwin && buildType == "debug"
> +          ) "-C split-debuginfo=packed "
> +          # Workaround the existing RUSTFLAGS specified as a list.
> +          + interpolateString (args.RUSTFLAGS or "");

Is this specification as a list already happening or an extension? The previous code didn't do that, so I suspect that this would be a bug fix, if there were already cases for it?

With this upper-case spelling, I'd argue that this should be treated as an environment variable and thus lists should not be supported anywhere.

If we want a structured way to specify them, this should be come `rustFlags`?
