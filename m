From: "jerome-benoit" <jerome-benoit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mitmproxy
Date: Fri, 24 Jul 2026 16:54:59 +0000
Message-ID: <545297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545297
X-GitHub-Login: jerome-benoit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Use a nixpkgs-unstable checkout that includes 044a30626 (`python3Packages.msgpack: 1.1.2 -> 1.2.1`, landed 2026-07-15) or later.
2. Build the package:
   ```
   nix build github:NixOS/nixpkgs/nixpkgs-unstable#mitmproxy
   ```
3. The build fails during `pythonRuntimeDepsCheckHook`.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Relevant log output
```console
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.3-py3-none-any.whl
  - msgpack<=1.1.2,>=1.0.0 not satisfied by version 1.2.1
error: Cannot build '/nix/store/lf0q7pkms16ca3rxa9jha8r0kx56rs81-python3.14-mitmproxy-12.2.3.drv'.
       Reason: builder failed with exit code 1.
```
### Additional context

`mitmproxy` 12.2.3 pins `msgpack>=1.0.0,<=1.1.2` (upstream `pyproject.toml`), but `python3Packages.msgpack` was bumped `1.1.2 -> 1.2.1` in 044a30626 (landed 2026-07-15). `msgpack` is not in mitmproxy's `pythonRelaxDeps`, so `pythonRuntimeDepsCheckHook` rejects the built wheel: `msgpack<=1.1.2,>=1.0.0 not satisfied by version 1.2.1`.

Note on Hydra: the last Hydra build (`mitmproxy-12.2.3`, 2026-07-08) is green but predates the msgpack bump (2026-07-15); mitmproxy has not been re-evaluated since, so this is not a local issue — current master HEAD still has msgpack 1.2.1 and no `msgpack` relax, so a rebuild would fail identically on all platforms.

Suggested fix: add `"msgpack"` to `pythonRelaxDeps` in `pkgs/development/python-modules/mitmproxy/default.nix` (the upstream upper bound is conservative; msgpack 1.2.1 is API-compatible for mitmproxy's usage). A durable fix is an upstream cap bump in mitmproxy/mitmproxy.

---
*Disclosure (per Nixpkgs automation/AI policy): this report was drafted with LLM-based assistance and reviewed by the submitter before posting.*

### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - channels(root): `"darwin, nixpkgs"`
 - nixpkgs: `/nix/store/gayq9gr5vs0frhshsz9j5q4xf0bb0rsb-source`
```
### Notify maintainers

@SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [X] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/545297
