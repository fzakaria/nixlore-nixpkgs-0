From: "Daviey" <Daviey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.sphinx-prompt: strict requests dependency breaks dependent packages
Date: Tue, 07 Oct 2025 18:32:02 +0000
Message-ID: <449603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449603
X-GitHub-Login: Daviey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

python3Packages.sphinx-prompt version 1.10.0 has a strict version pin `requests==2.32.4` in its pyproject.toml, which conflicts with nixpkgs unstable's current python3Packages.requests version 2.32.5. This causes runtime dependency check failures for all packages that depend on sphinx-prompt, including incus-lts.

### Steps To Reproduce

```bash
nix build nixpkgs#incus-lts
```

### Expected behavior

Build should succeed. The requests version difference (2.32.4 vs 2.32.5) is only a patch-level change and should be compatible.

### Build log

```
error: builder for '/nix/store/j6fl42ycmsw779a7mbdzrqjfhpf4jqws-python3.13-sphinx-prompt-1.10.0.drv' failed with exit code 1;
       last 25 log lines:
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for sphinx_prompt-0.0.0-py3-none-any.whl
       >   - requests==2.32.4 not satisfied by version 2.32.5
       For full logs, run:
         nix log /nix/store/j6fl42ycmsw779a7mbdzrqjfhpf4jqws-python3.13-sphinx-prompt-1.10.0.drv
```

### Additional context

**Root cause:** upstream sphinx-prompt uses exact version pinning (requests==2.32.4) instead of a version range.

**Upstream fix in progress:** https://github.com/sbrunner/sphinx-prompt/pull/609

**Suggested temporary workaround for nixpkgs** - add to `/pkgs/development/python-modules/sphinx-prompt/default.nix`:
```nix
dontCheckRuntimeDeps = true;
```

This can be reverted once upstream releases a fixed version with relaxed version constraints.

### Notify maintainers

@kaction

### Metadata

- System: `x86_64-linux`
- Channel: `nixos-unstable`
- Nixpkgs revision: `8913c168d1c56dc49a7718685968f38752171c3b`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/449603
