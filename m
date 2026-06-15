From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-lc: generate Rust bindings
Date: Mon, 15 Jun 2026 01:56:46 +0000
Message-ID: <531534.r4494008461@nixpkgs.nixlore.dev>
In-Reply-To: <531534@nixpkgs.nixlore.dev>
References: <531534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531534#pullrequestreview-4494008461
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

thanks! unfortunately, i can't figure out how to actually use this as-is. i created a simple cargo project with this as the Cargo.toml:
```toml
[package]
name = "aws-lc-sys-test"
version = "0.1.0"
edition = "2024"

[dependencies.aws-lc-sys]
git = "https://github.com/aws/aws-lc-rs"
rev = "0dd2db4676e21e8b79309dfb0c4ec61d0778b2ef"
package = "aws-lc-sys"
```
and can't get the package to build with:
- `AWS_LC_SYSTEM_DIR=[path from nix-build -A aws-lc] cargo build`: fails with ``called `Result::unwrap()` on an `Err` value: "Include directory not found: /nix/store/s9s2h4hlpv660vrlcb1fjzdbkxl2ijj9-aws-lc-5.0.0/include\nVerify AWS_LC_SYS_SYSTEM_DIR points to a valid installation."``
- `AWS_LC_SYSTEM_DIR=[path from nix-build -A aws-lc.dev] cargo build`: fails with ``called `Result::unwrap()` on an `Err` value: "No crypto library found in /nix/store/wm6rq22laq96x34c51jhr18fcvvd8sps-aws-lc-5.0.0-dev/lib\nExpected one of: libcrypto.a, libcrypto-awslc.a, libcrypto.so, libcrypto-awslc.so"``

adding `AWS_LC_SYS_SYSTEM_BINDINGS` doesn't seem to change anything. this seems to be because of these rules here: https://github.com/aws/aws-lc-rs/tree/main/aws-lc-sys#bindings-resolution, which are broken by these being in separate outputs.

were you able to get such a use case to work as-is? if not, we might have to restructure how the outputs are used (maybe `share/rust` needs to be in `$lib` instead of `$dev`?).
