From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.4 -> 2.4.5
Date: Fri, 29 Aug 2025 17:38:33 +0000
Message-ID: <438315.c3237756517@nixpkgs.nixlore.dev>
In-Reply-To: <438315@nixpkgs.nixlore.dev>
References: <438315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438315#issuecomment-3237756517
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438315`
Commit: `2e8bcf165b66b36b768e64a6c59c753f7e332a98`

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-darwin`

deno
<pre>command /nix/var/nix/builds/nix-build-deno-2.4.5.drv-1/b/source/target/x86_64-apple-darwin/release/deno run --check --inspect-brk=127.0.0.1:9242 /nix/var/nix/builds/nix-build-deno-2.4.5.drv-1/b/source/tests/testdata/inspector/test.ts
command cwd /nix/var/nix/builds/nix-build-deno-2.4.5.drv-1/b/source/tests
STDERR: error: Failed to start inspector server at "127.0.0.1:9242"

thread 'inspector::inspector_with_ts_files' panicked at tests/integration/inspector_tests.rs:122:5:
"error: Failed to start inspector server at \"127.0.0.1:9242\"" does not start with ["Debugger listening on "]

failures:
    inspector::inspector_connect
    inspector::inspector_connect_non_ws
    inspector::inspector_json_list
    inspector::inspector_memory
    inspector::inspector_profile
    inspector::inspector_runtime_evaluate_does_not_crash
    inspector::inspector_with_ts_files

test result: FAILED. 772 passed; 7 failed; 12 ignored; 0 measured; 53 filtered out; finished in 494.27s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>

---

Error logs: `aarch64-darwin`

deno
<pre>[crypto/crypto_key_test 047.96] ./tests/unit_node/crypto/crypto_key_test.ts => generateKeyPair large pem ... ok (7s)
[crypto/crypto_key_test 063.64] ./tests/unit_node/crypto/crypto_key_test.ts => generateKeyPair promisify ... ok (15s)
[crypto/crypto_key_test 084.87] ./tests/unit_node/crypto/crypto_key_test.ts => RSA export private JWK ... ok (21s)
[crypto/crypto_key_test 084.88] ./tests/unit_node/crypto/crypto_key_test.ts => X509Certificate checkHost ... ok (0ms)
[crypto/crypto_key_test 084.88] ./tests/unit_node/crypto/crypto_key_test.ts => curve25519 generate valid private jwk ... ok (0ms)
[crypto/crypto_key_test 084.89]
[crypto/crypto_key_test 084.89] ok | 70 passed | 0 failed (1m14s)
[crypto/crypto_key_test 084.89]

thread 'node_unit_tests::crypto_key_test' panicked at tests/util/server/src/lib.rs:406:9:
test_server exited unexpectedly exit status: 1
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    node_unit_tests::crypto_key_test

test result: FAILED. 778 passed; 1 failed; 12 ignored; 0 measured; 53 filtered out; finished in 291.02s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>
