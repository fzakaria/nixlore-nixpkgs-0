From: "sebfried" <sebfried@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buzz-cli: init at 0.1.0-unstable-2026-08-27
Date: Wed, 05 Aug 2026 01:27:32 +0000
Message-ID: <549341.rc3717305373@nixpkgs.nixlore.dev>
In-Reply-To: <549341.rc3717149921@nixpkgs.nixlore.dev>
References: <549341@nixpkgs.nixlore.dev> <549341.rc3717149921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549341#discussion_r3717305373
X-GitHub-Login: sebfried
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buzz-cli/package.nix b/pkgs/by-name/bu/buzz-cli/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) {
> +    # Avoid nondeterministic LC_UUIDs emitted by ld64 on arm64.
> +    RUSTFLAGS = "-C link-arg=-Wl,-no_uuid";
> +  };
> +
> +  preBuild = ''
> +    # Remap transient paths embedded by vendored dependencies.
> +    export RUSTFLAGS="--remap-path-prefix=$NIX_BUILD_TOP=/build ''${RUSTFLAGS:-}"

Nothing is vendored in the upstream Buzz source tree. Here, “vendored dependencies” refers to the fixed-output Cargo dependency tree created by rustPlatform.buildRustPackage from Cargo.lock via cargoHash. This is the standard nixpkgs mechanism for reproducible, network-isolated Rust builds, and the vendor tree is not installed in the package output. There is therefore nothing upstream to unvendor. The comment is misleading, though, so I’ll reword it to: # Remap transient Nix build paths for reproducible output.

Automation/AI disclosure: OpenAI Codex (gpt-5.6-sol) assisted with drafting this reply. I reviewed it and accept responsibility for its contents.
