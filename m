From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.buildRustPackage: miscelaneous modernization to unify `unpackPhase` and `cargoDeps.unpackPhase`
Date: Thu, 21 Aug 2025 18:50:21 +0000
Message-ID: <435278.rc2291877247@nixpkgs.nixlore.dev>
In-Reply-To: <435278.rc2291119051@nixpkgs.nixlore.dev>
References: <435278@nixpkgs.nixlore.dev> <435278.rc2291119051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435278#discussion_r2291877247
X-GitHub-Login: ShamrockLee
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

> Is this specification as a list already happening or an extension?

It is already happening.
Violated packages (via tree-wide evaluation):
- alvr
- asusctl
- cosmic-edit
- mitra
- proxmox-backup-client

> The previous code didn't do that

The previous code expect it to be string-concatable via the `+` operator, which indicates that it should be a string. However, it is only string-concatenated in the `lib.optionalAttrs` block requiring `buildType == debug`, which is seldom triggered.

> If we want a structured way to specify them, this should be come `rustFlags`?

I think so. While implementing #359744, I gradually think that we should prepend `goFlags`/`rustFlags` explicitly to the compiler flags instead of relying on the `GOFLAGS`/`RUSTFLAGS` environment variables. Let's implement such interface change in a separate PR.
