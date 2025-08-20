From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rerun: fix wasm --no-modules build failure
Date: Wed, 20 Aug 2025 00:34:58 +0000
Message-ID: <434890.c3203495986@nixpkgs.nixlore.dev>
In-Reply-To: <434890@nixpkgs.nixlore.dev>
References: <434890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434890#issuecomment-3203495986
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434890`
Commit: `a0c17836f0b41ab04f6ad82748aa596c08dfae5d`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist

  :white_check_mark: 3 packages built:

- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist
- rerun

---

Error logs: `x86_64-darwin`

python312Packages.rerun-sdk
<pre>   Compiling log-once v0.4.1
   Compiling uuid v1.17.0
   Compiling datafusion-doc v47.0.0
   Compiling puffin v0.19.1
   Compiling datafusion-expr v47.0.0
   Compiling re_log v0.24.0 (/private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/crates/utils/re_log)
   Compiling re_byte_size v0.24.0 (/private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/crates/utils/re_byte_size)
   Compiling litrs v0.4.1
   Compiling document-features v0.2.11
error: could not compile `document-features` (lib)

Caused by:
  could not execute process `rustc --crate-name document_features --edition=2018 /private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/rerun-0.24.0-vendor/document-features-0.2.11/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts,future-incompat --crate-type proc-macro --emit=dep-info,link -C prefer-dynamic -C embed-bitcode=no -C debug-assertions=off --cfg 'feature="default"' --check-cfg 'cfg(docsrs,test)' --check-cfg 'cfg(feature, values("default", "self-test"))' -C metadata=9805aa1eedb29c18 -C extra-filename=-7f0ee7632fed1ba4 --out-dir /private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/target/release/deps -C linker=/nix/store/qbf7hqhchdjwj4ikpxm42ld1cwpi44zh-clang-wrapper-19.1.7/bin/cc -C strip=debuginfo -L dependency=/private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/target/release/deps --extern litrs=/private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/target/release/deps/liblitrs-a741bfe0e35355db.rlib --extern proc_macro --cap-lints allow` (never executed)

Caused by:
  No such file or directory (os error 2)
warning: build failed, waiting for other jobs to finish...
💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with "exit status: 101": `env -u CARGO PYO3_ENVIRONMENT_SIGNATURE="cpython-3.12-64bit" PYO3_PYTHON="/nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/bin/python3.12" PYTHON_SYS_EXECUTABLE="/nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/bin/python3.12" "cargo" "rustc" "--jobs" "2" "--target" "x86_64-apple-darwin" "--message-format" "json-render-diagnostics" "--locked" "--offline" "--config" "env.RERUN_BUILDING_WHEEL=\"1\"" "--manifest-path" "/private/tmp/nix-build-python3.12-rerun-sdk-0.24.0.drv-0/source/rerun_py/Cargo.toml" "--release" "--lib" "--" "-C" "link-arg=-undefined" "-C" "link-arg=dynamic_lookup" "-C" "link-args=-Wl,-install_name,@rpath/rerun_bindings.abi3.so" "-C" "strip=symbols"`</pre>
