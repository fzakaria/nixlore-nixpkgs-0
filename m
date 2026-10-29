From: "andreaserradev-gbj" <andreaserradev-gbj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-26.05] python3Packages.fastmcp: apply upstream teardown fix for anyio >= 4.14
Date: Thu, 29 Oct 2026 07:12:28 +0000
Message-ID: <580411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580411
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
current cancel scope`).

This applies the upstream fix rather than disabling the tests. The fix is
PrefectHQ/fastmcp#4363 ("fix(proxy): shield stateful proxy disconnect during
session teardown"), first released in **fastmcp 3.4.3** — v3.4.0/3.4.1/3.4.2
predate it. It wraps the forced disconnect in `anyio.CancelScope(shield=True)`
so the cleanup completes instead of aborting at the first cancellation
checkpoint while the server session's exit stack unwinds.

The upstream commit does not apply to 3.2.3 unmodified, for two reasons, both
handled here:

1. It edits `fastmcp_slim/fastmcp/server/providers/proxy.py` (the layout after
   the `src/` → `fastmcp_slim/` restructure, which landed in 3.3.0); 3.2.3 still
   uses `src/fastmcp/server/providers/proxy.py`. Hence
   `stripLen = 2; extraPrefix = "src/";`.
2. 3.2.3's `proxy.py` never imports `anyio`, so the patched line raises
   `NameError` at teardown. `postPatch` inserts the missing import.

Verification — full nix build of `python313Packages.fastmcp` at the rev the
channel broke on (`08d3a97586f6`, 26.05.20261028), with this change applied to
tree of the package on the branch:

```console
before: 3 failed, 4707 passed, 2 skipped, 68 deselected, 14 xfailed
after:  0 failed, 4710 passed, 2 skipped, 68 deselected, 14 xfailed
```

4710 = 4707 + the three previously failing proxy tests, which now run and
pass; nothing is deselected beyond what the package already deselected. Also
checked that `anyio` is already in `fastmcp`'s runtime dependencies, so the
added import needs no new input.

Non-nix differential repro is in the linked issue: fastmcp 3.2.3 + anyio 4.14.2
or 4.15.1 fails those three tests, anyio 4.13.0 passes all five, deterministic.

This is a stable-only regression fix, not a backport: fastmcp 3.2.3 no longer
exists on master, and master (fastmcp 3.4.7 + anyio 4.15.1) already contains
the fix, so there is no master commit to cherry-pick. The patch should be
dropped when `fastmcp` on this branch reaches >= 3.4.3.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/580411
base-commit: c683c5fad7b4c85f9c0b27fb90cd4e50429fac9b
