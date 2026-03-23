From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rumdl: 0.1.42 -> 0.1.58
Date: Mon, 23 Mar 2026 16:52:30 +0000
Message-ID: <502565.rc2976294140@nixpkgs.nixlore.dev>
In-Reply-To: <502565.rc2975206097@nixpkgs.nixlore.dev>
References: <502565@nixpkgs.nixlore.dev> <502565.rc2975206097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502565#discussion_r2976294140
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
> @@ -37,16 +37,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>      # Building all tests takes too long, and filtering by profile does not solve it.
>      # It also causes flaky results on Darwin in Hydra.
> -    "--test"
> -    "cli_*"
> -
> -    # Prefer the "smoke" profile over "ci" to exclude flaky tests: https://github.com/rvben/rumdl/pull/341
> -    "--profile"
> -    "smoke"

Thanks for the updates. We should skip, drop, or fix them in the upstream. If we merge the current changes, Hydra might become flaky again.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502565`
Commit: `246db1639e7d324c1cd6a6cedf8a5b27969fb841`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rumdl

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `x86_64-darwin`

rumdl
<pre>    testtest line
    test output::tests::test_output_writer_write_methods ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

  stderr ---
    error message

        PASS [   0.023s] rumdl output::tests::test_severity_variations
  stdout ---

    running 1 test
    test output::tests::test_severity_variations ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

        FAIL [   0.027s] rumdl lsp::tests::test_multiple_tcp_connections
        FAIL [   0.029s] rumdl lsp::tests::test_tcp_server_bind
error: test run failed</pre>

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rumdl

---

Error logs: `aarch64-darwin`

rumdl
<pre>    testtest line
    test output::tests::test_output_writer_write_methods ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

  stderr ---
    error message

        PASS [   0.025s] rumdl output::tests::test_severity_variations
  stdout ---

    running 1 test
    test output::tests::test_severity_variations ... ok

    test result: ok. 1 passed; 0 failed; 0 ignored; 0 measured; 4912 filtered out; finished in 0.00s

        FAIL [   0.036s] rumdl lsp::tests::test_multiple_tcp_connections
        FAIL [   0.031s] rumdl lsp::tests::test_tcp_server_bind
error: test run failed</pre>
