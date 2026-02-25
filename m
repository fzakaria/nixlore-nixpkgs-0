From: "connorads" <connorads@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.gradio: 6.5.1 requires tomlkit<0.14.0 but nixpkgs has 0.14.0
Date: Wed, 25 Feb 2026 13:11:16 +0000
Message-ID: <494024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494024
X-GitHub-Login: connorads
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Building `python3Packages.gradio` (6.5.1) fails during `pythonRuntimeDepsCheckHook` on darwin:
```
- tomlkit<0.14.0,>=0.12.0 not satisfied by version 0.14.0
```
Gradio 6.5.1 declares a strict upper bound on tomlkit (`<0.14.0`) but nixpkgs now ships tomlkit 0.14.0. This breaks `rembg` which depends on gradio.

### Steps to reproduce
```shell
nix build github:NixOS/nixpkgs/nixpkgs-unstable#python3Packages.gradio
```
### Expected behaviour

`python3Packages.gradio` builds successfully, or the tomlkit upper bound is relaxed via `pythonRelaxDeps`.

### Relevant log output
```
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit<0.14.0,>=0.12.0 not satisfied by version 0.14.0
```
Note: there is also a secondary issue where `passthru.tests.sans-reverse-dependencies` calls `gradio.override { ... }` which fails after applying `overridePythonAttrs` (the `override` attribute is stripped). Any local workaround needs to preserve `override` from the original package.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/494024
