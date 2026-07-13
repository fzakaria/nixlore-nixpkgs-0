From: "eztakesin" <eztakesin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libffi: trampoline allocation asserts on macOS 27 beta, breaking python "import ctypes"
Date: Mon, 13 Jul 2026 09:19:21 +0000
Message-ID: <541367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541367
X-GitHub-Login: eztakesin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

On the macOS 27 pre-release, **any nixpkgs Python crashes with SIGABRT the moment it executes `import ctypes`**:
```
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
Abort trap: 6
```
The crashing library is darwin's default `pkgs.libffi`, which since #354108 is the **Apple libffi fork** (`libffi-40`). The macOS 27 beta kernel appears to reject the trampoline-table allocation mechanism this (older) Apple source release uses. Apple has not published any source tag newer than `libffi-40` in [apple-oss-distributions/libffi](https://github.com/apple-oss-distributions/libffi/tags), so there is currently nothing to bump to.

This also breaks **builds** that run Python with ctypes at build time — e.g. `nodejs` fails in its configure phase (gyp) with the same assertion — so on this OS the failure surfaces both at runtime and in local builds.

### Steps to reproduce

On macOS 27 beta (aarch64-darwin):
```console
$ nix run nixpkgs#python3 -- -c 'import ctypes'
Assertion failed: (trampoline_handle), function ffi_trampoline_table_alloc_block_invoke, file closures.c, line 258.
```
Crash thread (from the macOS crash report):
```
libsystem_c.dylib          __assert_rtn
libffi.7.dylib             __ffi_trampoline_table_alloc_block_invoke
libdispatch.dylib          _dispatch_once_callout
libffi.7.dylib             ffi_closure_alloc
_ctypes.cpython-314-darwin.so  _ctypes_mod_exec
libpython3.14.dylib        PyModule_ExecDef
```
Minimal C reproducer (no Python involved):
```c
#include <ffi.h>
#include <stdio.h>
static void fn(ffi_cif *cif, void *ret, void **args, void *ud){ *(ffi_sarg*)ret = 42; }
int main(){
  ffi_cif cif; void *code;
  ffi_closure *cl = ffi_closure_alloc(sizeof(ffi_closure), &code);
  if(!cl){ printf("closure_alloc FAILED\n"); return 1; }
  ffi_prep_cif(&cif, FFI_DEFAULT_ABI, 0, &ffi_type_sint, NULL);
  ffi_prep_closure_loc(cl, &cif, fn, NULL, code);
  printf("closure call ret=%d\n", ((int(*)(void))code)());
  return 0;
}
```
### What I verified

| Test (all on the same machine) | Result |
|---|---|
| nixpkgs python3 (3.14.6, current unstable) `import ctypes` | ❌ assertion abort |
| nixpkgs python3 from a July 5 pin (older stdenv) | ❌ identical abort → not a recent nixpkgs regression |
| `/usr/bin/python3` (OS-shipped libffi) | ✅ works — Apple's in-OS libffi has been updated for this kernel |
| C reproducer linked against `pkgs.libffi` (= Apple `libffi-40`) | ❌ assertion abort |
| C reproducer linked against **`pkgs.libffiReal` (upstream 3.5.2)** | ✅ `closure call ret=42` |

So this is specific to the Apple fork sources on the new OS; **upstream MIT libffi 3.5.2 handles macOS 27's trampoline restrictions fine**.

Workaround I'm running with:
```nix
python3 = prev.python3.override { libffi = final.libffiReal; };
```
(costs a full local rebuild of the Python stack, but restores ctypes.)

### Expected behaviour

`import ctypes` works, as it does with upstream libffi on the same kernel.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

### Possible directions

- Switch darwin's default `libffi` (or at least CPython's) back to `libffiReal` until Apple publishes libffi sources compatible with the new OS generation, or
- carry a patch on `darwin.libffi`'s trampoline allocation if one exists.

Happy to test patches — I have permanent access to the affected OS.

### Related

- #380786 (same assertion, GitHub-Actions-runner environment; closed as runner limitation — this report is real hardware)
- #354108 (the switch of darwin `libffi` to Apple's fork)

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/51z7p4g46ybpi81ipn10c9fs2i0vvqs3-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@emilazy @Samasaur1 @reckenrode @toonn @NixOS/darwin-core

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/541367
