From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dprint: 0.57.4 -> 0.60.1
Date: Tue, 06 Oct 2026 07:11:08 +0000
Message-ID: <570789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570789
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dprint/dprint/compare/0.57.4...0.60.1

Changelog: https://github.com/dprint/dprint/releases/tag/0.60.1

Without adding `__darwinAllowLocalNetworking`, new tests failed in Darwin sandbox mode.
```plaintext
failures:

---- utils::url::test::downloads_from_server stdout ----

thread 'utils::url::test::downloads_from_server' (100567) panicked at crates/dprint/src/utils/url.rs:800:63:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- utils::url::test::downloads_through_http_proxy stdout ----

thread 'utils::url::test::downloads_through_http_proxy' (100568) panicked at crates/dprint/src/utils/url.rs:800:63:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- utils::url::test::request_error_message_says_when_proxy_is_unreachable stdout ----

thread 'utils::url::test::request_error_message_says_when_proxy_is_unreachable' (100570) panicked at crates/dprint/src/utils/url.rs:762:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }

---- utils::url::test::request_error_message_when_cannot_connect stdout ----

thread 'utils::url::test::request_error_message_when_cannot_connect' (100571) panicked at crates/dprint/src/utils/url.rs:634:59:
called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }


failures:
    utils::url::test::downloads_from_server
    utils::url::test::downloads_through_http_proxy
    utils::url::test::request_error_message_says_when_proxy_is_unreachable
    utils::url::test::request_error_message_when_cannot_connect

test result: FAILED. 1017 passed; 4 failed; 0 ignored; 0 measured; 5 filtered out; finished in 7.07s

error: test failed, to rerun pass `-p dprint --bin dprint`
error: Cannot build '/nix/store/qdvvwmmbh3a06738y4yg6lfvlkhn157l-dprint-0.60.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/l76khhvfqr7zdk53w6p3bhpqza5nvv8f-dprint-0.60.1
       Last 25 log lines:
       > ---- utils::url::test::downloads_through_http_proxy stdout ----
       >
       > thread 'utils::url::test::downloads_through_http_proxy' (100568) panicked at crates/dprint/src/utils/url.rs:800:63:
       > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
       >
       > ---- utils::url::test::request_error_message_says_when_proxy_is_unreachable stdout ----
       >
       > thread 'utils::url::test::request_error_message_says_when_proxy_is_unreachable' (100570) panicked at crates/dprint/src/utils/url.rs:762:59:
       > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
       >
       > ---- utils::url::test::request_error_message_when_cannot_connect stdout ----
       >
       > thread 'utils::url::test::request_error_message_when_cannot_connect' (100571) panicked at crates/dprint/src/utils/url.rs:634:59:
       > called `Result::unwrap()` on an `Err` value: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
       >
       >
       > failures:
       >     utils::url::test::downloads_from_server
       >     utils::url::test::downloads_through_http_proxy
       >     utils::url::test::request_error_message_says_when_proxy_is_unreachable
       >     utils::url::test::request_error_message_when_cannot_connect
       >
       > test result: FAILED. 1017 passed; 4 failed; 0 ignored; 0 measured; 5 filtered out; finished in 7.07s
       >
       > error: test failed, to rerun pass `-p dprint --bin dprint`
       For full logs, run:
         nix log /nix/store/qdvvwmmbh3a06738y4yg6lfvlkhn157l-dprint-0.60.1.drv
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/570789
base-commit: 05b29e3f2dd329ac7e5081b20cef30f1baaf9468
