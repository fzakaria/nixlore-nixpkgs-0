From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrkflw: 0.7.3 -> 0.8.0
Date: Fri, 24 Apr 2026 09:55:16 +0000
Message-ID: <512536.c4312293208@nixpkgs.nixlore.dev>
In-Reply-To: <512536@nixpkgs.nixlore.dev>
References: <512536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512536#issuecomment-4312293208
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fishing around I found a package that has set the following
```nix
  # hyper uses SystemConfiguration.framework to read system proxy settings.
  # Allow access to the Mach service to prevent the tests from failing.
  sandboxProfile = ''
    (allow mach-lookup (global-name "com.apple.SystemConfiguration.configd"))
  '';
```
[dezoomify-rs](https://github.com/NixOS/nixpkgs/blob/84ca134dad97af97604534f6b30943b2bc52b6f7/pkgs/by-name/de/dezoomify-rs/package.nix#L34-L38)

I think this might be what we need as it seems that hyper is a dependency for reqwest

nixpkgs-gha-review log:

## `nixpkgs-review` result for [#512536](https://github.com/NixOS/nixpkgs/pull/512536)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512536`
Commit: [`aed855597c6e717422a6a760202e69d6ee816e61`](https://github.com/NixOS/nixpkgs/commit/aed855597c6e717422a6a760202e69d6ee816e61) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aed855597c6e717422a6a760202e69d6ee816e61..pull/512536/head))
Merge: [`ecae5964c452d51b24256892dfca08570f1ec716`](https://github.com/NixOS/nixpkgs/commit/ecae5964c452d51b24256892dfca08570f1ec716)

Logs: https://github.com/FKouhai/nixpkgs-review-gha/actions/runs/24860440608

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wrkflw

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `x86_64-darwin`

wrkflw
<pre>
thread &#x27;action_resolver::tests::fetch_tests::fetch_with_sub_path&#x27; (170562) panicked at /nix/build/nix-28740-3779165613/wrkflw-0.8.0-vendor/source-registry-0/once_cell-1.21.3/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

---- action_resolver::tests::fetch_tests::fetch_success_parses_action_yml stdout ----

thread &#x27;action_resolver::tests::fetch_tests::fetch_success_parses_action_yml&#x27; (170561) panicked at /nix/build/nix-28740-3779165613/wrkflw-0.8.0-vendor/source-registry-0/once_cell-1.21.3/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

failures:
    action_resolver::tests::fetch_tests::auth_redirect_does_not_leak_token
    action_resolver::tests::fetch_tests::auth_retry_on_404_with_token_succeeds
    action_resolver::tests::fetch_tests::fetch_404_without_token_returns_error
    action_resolver::tests::fetch_tests::fetch_success_parses_action_yml
    action_resolver::tests::fetch_tests::fetch_with_sub_path

test result: FAILED. 393 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.23s

error: test failed, to rerun pass `-p wrkflw-executor --lib`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- wrkflw

---

Error logs: `aarch64-darwin`

wrkflw
<pre>
thread &#x27;action_resolver::tests::fetch_tests::fetch_success_parses_action_yml&#x27; (87141) panicked at /nix/build/nix-9026-146509416/wrkflw-0.8.0-vendor/source-registry-0/once_cell-1.21.3/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

---- action_resolver::tests::fetch_tests::fetch_with_sub_path stdout ----

thread &#x27;action_resolver::tests::fetch_tests::fetch_with_sub_path&#x27; (87142) panicked at /nix/build/nix-9026-146509416/wrkflw-0.8.0-vendor/source-registry-0/once_cell-1.21.3/src/lib.rs:1311:25:
Lazy instance has previously been poisoned

failures:
    action_resolver::tests::fetch_tests::auth_redirect_does_not_leak_token
    action_resolver::tests::fetch_tests::auth_retry_on_404_with_token_succeeds
    action_resolver::tests::fetch_tests::fetch_404_without_token_returns_error
    action_resolver::tests::fetch_tests::fetch_success_parses_action_yml
    action_resolver::tests::fetch_tests::fetch_with_sub_path

test result: FAILED. 393 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.16s

error: test failed, to rerun pass `-p wrkflw-executor --lib`</pre>
