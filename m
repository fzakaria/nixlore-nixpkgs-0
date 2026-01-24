From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] norgolith: init at 0.3.1
Date: Sat, 24 Jan 2026 22:58:19 +0000
Message-ID: <483351.c3795672811@nixpkgs.nixlore.dev>
In-Reply-To: <483351@nixpkgs.nixlore.dev>
References: <483351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483351#issuecomment-3795672811
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some tests fail on `darwin`. The package works excellent on `linux` though :+1:

I think setting `__darwinAllowLocalNetworking = true;` fixes this, but I'm not sure.

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 483351`
Commit: [`ccd0c56db4ab1ec065d433b13253c33d6132a1c3`](https://github.com/NixOS/nixpkgs/commit/ccd0c56db4ab1ec065d433b13253c33d6132a1c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccd0c56db4ab1ec065d433b13253c33d6132a1c3..pull/483351/head))
Merge: [`8f2f46b2fe9506b9e2dff209070363edf4467fed`](https://github.com/NixOS/nixpkgs/commit/8f2f46b2fe9506b9e2dff209070363edf4467fed)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/21322751467

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- norgolith

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- norgolith

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- norgolith

---

Error logs: `x86_64-darwin`

norgolith
<pre>  Cancelling [ 00:00:00] ======&gt;        3/7: 1 running, 0 passed, 0 skipped
             [ 00:00:00] norgolith::bin/lith tests::test_find_dir_in_current_dir

        PASS [   0.093s] norgolith::bin/lith fs::tests::test_find_dir_in_current_dir
------------
     Summary [   0.193s] 4/7 tests run: 3 passed, 1 failed, 0 skipped
        FAIL [   0.096s] norgolith::bin/lith cli::tests::test_check_and_serve
warning: 3/7 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:00] ========&gt;      4/7: 1 running, 0 passed, 0 skipped
             [ 00:00:00] norgolith::bin/lith tests::test_find_dir_in_current_dir

error: test run failed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- norgolith

---

Error logs: `aarch64-darwin`

norgolith
<pre>    failures:
        cli::tests::test_check_and_serve

    test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 6 filtered out; finished in 0.00s

  stderr ---
    Error: Operation not permitted (os error 1)

    Location:
        src/cli.rs:344:29

  Cancelling due to test failure: 2 tests still running
        PASS [   0.023s] norgolith::bin/lith cli::tests::test_is_port_available
        PASS [   0.031s] norgolith::bin/lith cli::tests::test_init_site_with_name
------------
     Summary [   0.034s] 3/7 tests run: 2 passed, 1 failed, 0 skipped
        FAIL [   0.018s] norgolith::bin/lith cli::tests::test_check_and_serve
warning: 4/7 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:00] ======&gt;        3/7: 0 running, 0 passed, 0 skipped
error: test run failed</pre>
