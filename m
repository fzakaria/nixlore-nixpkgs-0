From: "andreaserradev-gbj" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fastmcp
Date: Thu, 29 Oct 2026 06:34:00 +0000
Message-ID: <580398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580398
X-GitHub-Login: andreaserradev-gbj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure: fastmcp
```
$ nix build github:NixOS/nixpkgs/08d3a97586f6b6343b3b5e799980773629432610#mcp-nixos
```

`python313Packages.fastmcp` 3.2.3 fails its `pytestCheckPhase` on the nixos-26.05
channel since the anyio 4.15.1 backport reached it, which makes `mcp-nixos` (and
any other dependent) unbuildable.

## Nixpkgs version

Stable (26.05), channel rev `08d3a97586f6b6343b3b5e799980773629432610`
(26.05.20261028).

## Steps to reproduce

1. Build `mcp-nixos` or `python313Packages.fastmcp` from a current nixos-26.05
   pin, e.g.:
   ```console
   $ nix build github:NixOS/nixpkgs/08d3a97586f6b6343b3b5e799980773629432610#mcp-nixos
   ```
2. The check phase fails with 3 of the 5 tests in
   `tests/server/providers/proxy/test_stateful_proxy_client.py` (see log below).

The channel moved from `718f670e` (26.05.20261026, anyio 4.13.0, builds fine)
to `08d3a97` (26.05.20261028, anyio 4.15.1, fails). Nothing else in fastmcp's
check closure changed between the two revs (pytest 9.0.3, pytest-asyncio 1.3.0,
httpx 0.28.1, starlette 1.1.0, fastmcp 3.2.3, mcp-nixos 2.4.3 all identical;
python 3.13.15 → 3.13.17 is exonerated below). The bump originates from
release-26.05 commit 6ac2b7169091d128a127bcbdabe414cca56cdb60
("python3Packages.anyio: 4.14.2 -> 4.15.1", cherry-picked from master
20f328cd6386a6a1efb410c81fa764eb6d3d73d0).

Minimal repro without nix (fastmcp 3.2.3 wheels in a venv, only anyio varied):

```console
$ python -m venv venv
$ venv/bin/pip install "fastmcp==3.2.3" "anyio==4.15.1" "pytest==9.0.3" "pytest-asyncio==1.3.0" "inline-snapshot==0.34.2" opentelemetry-sdk
$ git clone --depth 1 --branch v3.2.3 https://github.com/PrefectHQ/fastmcp && cd fastmcp
$ venv/bin/python -m pytest -q tests/server/providers/proxy/test_stateful_proxy_client.py
3 failed, 2 passed    # same RuntimeError under anyio 4.15.1 and 4.14.2
$ venv/bin/pip install "anyio==4.13.0"
$ venv/bin/python -m pytest -q tests/server/providers/proxy/test_stateful_proxy_client.py
5 passed              # anyio 4.13.0
```

Deterministic (same result every run, python 3.13.17 both sides).

## Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package. The latest build of
[nixpkgs.python313Packages.fastmcp.x86_64-linux](https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.python313Packages.fastmcp.x86_64-linux)
([build 350636200](https://hydra.nixos.org/build/350636200), succeeded) is from
2026-10-24 and predates the anyio bump reaching the branch — the Oct 26 channel
rev still carried anyio 4.13.0. Hydra has not yet built the broken combination;
given the deterministic repro above, its next evaluation of this job should
fail. That also explains why there is no binary substitute for the derivation
at `08d3a97` (it builds locally instead of substituting).

## Relevant log output

```console
fastmcp> FAILED tests/server/providers/proxy/test_stateful_proxy_client.py::TestStatefulProxyClient::test_concurrent_log_requests_no_mixing - RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
fastmcp> FAILED tests/server/providers/proxy/test_stateful_proxy_client.py::TestStatefulProxyClient::test_stateful_proxy - RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
fastmcp> FAILED tests/server/providers/proxy/test_stateful_proxy_client.py::TestStatefulProxyClient::test_multi_proxies_no_mixing - RuntimeError: Attempted to exit a cancel scope that isn't the current tasks's current cancel scope
fastmcp> = 3 failed, 4707 passed, 2 skipped, 68 deselected, 14 xfailed, 58 warnings in 78.37s =
error: Cannot build '/nix/store/wkwhxmwi2lca2cmfj597y5l065hfh8qd-python3.13-fastmcp-3.2.3.drv'.
```

The `RuntimeError` comes from `anyio/_backends/_asyncio.py:472`
(`CancelScope.__exit__`), unwound from
`fastmcp.client.client.Client.__aexit__` → `_disconnect()`.

## Additional context

- Cause: anyio 4.14.0 changed `CancelledError` propagation on cancel-scope exit
  ("Fixed cancelled cancel scopes on asyncio not propagating `CancelledError` on
  exit when the enclosing cancel scope has been effectively cancelled" —
  [versionhistory.rst](https://github.com/agronholm/anyio/blob/4.15.1/docs/versionhistory.rst));
  fastmcp 3.2.3's client teardown violates the stricter invariant. Upstream
  fixed the teardown in
  [PrefectHQ/fastmcp#4363](https://github.com/PrefectHQ/fastmcp/pull/4363),
  shipped in fastmcp >= 3.4. Master pairs anyio 4.15.1 with fastmcp 3.4.7 and
  builds; release-26.05 is on 3.2.3.
- Not a local-config artifact: the failing derivation is byte-identical to a
  pure evaluation of the pinned rev
  (`nix eval --raw github:NixOS/nixpkgs/08d3a97586f6b6343b3b5e799980773629432610#python313Packages.fastmcp.drvPath`
  → `/nix/store/wkwhxmwi2lca2cmfj597y5l065hfh8qd-python3.13-fastmcp-3.2.3.drv`,
  the exact drv that failed here), i.e. no overlays or channel mixing involved.
- Possible fixes: (1) deselect the three tests on release-26.05, following the
  package's existing `disabledTests` pattern — I can open that PR; (2) backport
  fastmcp >= 3.4 (large jump for stable); (3) revert anyio to 4.13.x on the
  branch if the backport wasn't security-driven.
- Disclosure per the automation/AI policy: this report was prepared with AI
  assistance; the analysis and every quoted verification (differential repro,
  drvPath identity, patched build result) were produced and reviewed in the
  same session.

## System metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.20261026.718f670`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/z40fynbhnw0d06q05mw2mznn49h1y9pk-source`
```

(The failing build was against the 26.05.20261028 pin; the host currently runs
the previous 26.05.20261026 pin, which builds `mcp-nixos` fine.)

## Notify maintainers

cc @GaetanLepage

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/580398
