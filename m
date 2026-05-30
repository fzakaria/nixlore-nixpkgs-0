From: "R0K0R" <R0K0R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bintools-wrapper: add bare ld symlink for pseudo-cross builds
Date: Sat, 30 May 2026 20:00:21 +0000
Message-ID: <526103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526103
X-GitHub-Login: R0K0R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

When `hostPlatform` and `buildPlatform` share the same config string (e.g. `x86_64-unknown-linux-gnu`) but differ in `gcc.arch` (e.g. `meteorlake` vs generic), nixpkgs treats the build as cross and creates a *prefixed* `bintools-wrapper` — but GCC's `collect2` identifies build==target by config string alone and calls bare `ld`, not the prefixed one. The bare `ld` doesn't exist in the wrapper, so any package that goes through `stdenvNoLibc` (musl, glibc, libgcc) fails with:

```
collect2: fatal error: cannot find 'ld'
compilation terminated.
```

This fix adds a `ld` → `${targetPrefix}ld` symlink (and likewise for `ld.bfd`) when `targetPrefix` is non-empty but the target config string matches the host — exactly the pseudo-cross condition.

The condition in full:

```nix
${optionalString (targetPrefix != "" && targetPlatform.config == stdenvNoCC.hostPlatform.config) ''
  if [ -e "$out/bin/${targetPrefix}ld${exeSuffix}" ]; then
    ln -sf "${targetPrefix}ld${exeSuffix}" "$out/bin/ld${exeSuffix}"
  fi
  if [ -e "$out/bin/${targetPrefix}ld.bfd${exeSuffix}" ]; then
    ln -sf "${targetPrefix}ld.bfd${exeSuffix}" "$out/bin/ld.bfd${exeSuffix}"
  fi
''}
```

- `targetPrefix != ""` — true only for cross/pseudo-cross wrappers; native builds have an empty prefix so no symlink is added there.
- `targetPlatform.config == stdenvNoCC.hostPlatform.config` — true only for pseudo-cross (same ISA, different microarch attrs); genuine cross has mismatched config strings so collect2 won't call bare `ld` there anyway.

## Motivation / context

Tested on an Intel Meteor Lake machine (`gcc.arch = "meteorlake"`) where the upstream config produces a pseudo-cross stdenv. `pkgs.musl` (built against `stdenvNoLibc`) previously failed at the `collect2: cannot find 'ld'` stage; with this patch it builds cleanly.

Reproduced and verified locally with `nix build --override-input nixpkgs path:/patched-nixpkgs`.

## Things done

- [x] I've read [`CONTRIBUTING.md`](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
- [x] Written a meaningful commit message
- [x] Tests added / existing tests still pass (build of `pkgs.musl` on affected hardware passes)

## Built on platform(s)

- [x] `x86_64-linux` (Meteor Lake, pseudo-cross stdenv with `gcc.arch = "meteorlake"`)

## Automation/AI policy

- [x] This contribution was assisted by an LLM. The `Assisted-by:` trailer is present in the commit: `Assisted-by: Claude claude-sonnet-4-6 (Anthropic)`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/526103
base-commit: e0aaa7072f00baf13199ba0edd66284efd626cbb
