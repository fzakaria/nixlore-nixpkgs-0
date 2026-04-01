From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: 0.1.0 -> 0.4.2, rewrite in Rust
Date: Wed, 01 Apr 2026 08:44:28 +0000
Message-ID: <504327.rc3020669776@nixpkgs.nixlore.dev>
In-Reply-To: <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
References: <504327@nixpkgs.nixlore.dev> <504327.patch.3ef9929bb2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504327#discussion_r3020669776
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yb/yb/package.nix b/pkgs/by-name/yb/yb/package.nix
> @@ -1,94 +1,206 @@
> [...]
> +                "-I${clangInclude}/${ver}/include";
> +
> +              # Skip the normal build — we only want the test binaries.
> +              buildPhase = ''
> +                cd rust
> +                cargo test --no-run \
> +                  -p yb-piv-harness --features integration-tests \
> +                  --target x86_64-unknown-linux-gnu --offline --release

The harness build hard-codes `--target x86_64-unknown-linux-gnu`, which will fail on non-x86_64 Linux builders (e.g. aarch64) and is inconsistent with `buildRustPackage` hooks (which use `stdenv.*Platform.rust.rustcTargetSpec`). Prefer omitting `--target` for this native-only NixOS test build, or derive it from `stdenv.hostPlatform.rust.rustcTargetSpec`/`stdenv.targetPlatform.rust.rustcTargetSpec` instead of hard-coding x86_64.
```suggestion
                  --offline --release
```
