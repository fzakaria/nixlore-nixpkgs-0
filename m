From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Fri, 01 May 2026 08:16:08 +0000
Message-ID: <514826.rc3172574837@nixpkgs.nixlore.dev>
In-Reply-To: <514826.rc3167959223@nixpkgs.nixlore.dev>
References: <514826@nixpkgs.nixlore.dev> <514826.rc3167959223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514826#discussion_r3172574837
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,97 +1,218 @@
> [...]
> +
> +                # Skip the normal build — we only want the test binaries.
> +                buildPhase = ''
> +                  cd rust
> +                  cargo test --no-run \
> +                    -p yb-piv-harness --features integration-tests \
> +                    --offline --release
> +                '';

The default buildPhase from rustPlatform builds the whole workspace, which is wasteful here since we only need the test binaries for yb-piv-harness.

I wasn't able to find a standard attribute that avoids this: cargoTestFlags with --no-run -p yb-piv-harness --features integration-tests would correctly compile (not run) the right test binaries in checkPhase, but the default buildPhase would still run first and build the entire workspace unnecessarily.

The custom buildPhase collapses both steps into a single cargo test --no-run call scoped to the right crate and feature flag.
