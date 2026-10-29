From: "andreaserradev-gbj" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] python3Packages.fastmcp: disable stateful proxy tests broken by anyio >= 4.14
Date: Thu, 29 Oct 2026 06:35:17 +0000
Message-ID: <580399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580399
X-GitHub-Login: andreaserradev-gbj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #580398.

`python313Packages.fastmcp` 3.2.3 fails its check phase on the nixos-26.05
channel since the anyio 4.15.1 backport (6ac2b7169091) reached the branch,
which makes `mcp-nixos` and other dependents unbuildable. anyio 4.14.0 changed
`CancelledError` propagation on cancel-scope exit, and fastmcp 3.2.3's `Client`
teardown (`__aexit__` → `_disconnect()`) now trips anyio's strict scope-exit
assertion (`Attempted to exit a cancel scope that isn't the current tasks's
current cancel scope`). Upstream fixed the teardown in
PrefectHQ/fastmcp#4363, shipped in fastmcp >= 3.4 — out of scope for this
branch, so this deselects the broken tests instead, following the package's
existing `disabledTests` pattern.

This is a stable-only regression, not a backport: fastmcp 3.2.3 no longer
exists on master, and master (fastmcp 3.4.7 + anyio 4.15.1) builds fine, so
there is no master commit to cherry-pick.

Because `disabledTests` compiles to a pytest `-k` expression (substring match),
the three names deselect six nodeids — the three failing ones plus three
currently-passing proxy-teardown tests:

- `test_stateful_proxy_client.py::TestStatefulProxyClient::test_concurrent_log_requests_no_mixing` (**fails**)
- `test_stateful_proxy_client.py::TestStatefulProxyClient::test_stateful_proxy` (**fails**)
- `test_stateful_proxy_client.py::TestStatefulProxyClient::test_multi_proxies_no_mixing` (**fails**)
- `test_stateful_proxy_client.py::TestStatefulProxyClient::test_stateless_proxy` (passes; collateral)
- `test_stateful_proxy_client.py::TestStatefulProxyClient::test_stateful_proxy_elicitation_over_http` (passes; collateral)
- `test_proxy_client.py::TestProxyClient::test_concurrent_log_requests_no_mixing` (passes; collateral)

(`test_stateful_proxy` also substring-matches the module path, i.e. the whole
`test_stateful_proxy_client.py` file — which is where the breakage lives.)

This block should be dropped when fastmcp on this branch moves to >= 3.4.

Verification (built from the pinned channel rev `08d3a97` with this change
applied via `overridePythonAttrs`):

```console
before: 3 failed, 4707 passed, 2 skipped, 68 deselected, 14 xfailed
after:  0 failed, 4704 passed, 2 skipped, 74 deselected, 14 xfailed
```

Non-nix differential repro is in the linked issue: fastmcp 3.2.3 + anyio 4.14.2
or 4.15.1 fails those three tests, anyio 4.13.0 passes all five, deterministic.

Disclosure per the automation/AI policy: this change and its verification were
prepared with AI assistance and reviewed by the submitter.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580399
base-commit: 8d871ad73126fdf45b8169e174c031990d162822
