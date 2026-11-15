From: "viberaven" <viberaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micropython: 1.27.0 -> 1.29.0
Date: Sun, 15 Nov 2026 12:11:33 +0000
Message-ID: <588549.c6894117688@nixpkgs.nixlore.dev>
In-Reply-To: <588549@nixpkgs.nixlore.dev>
References: <588549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588549#issuecomment-6894117688
X-GitHub-Login: viberaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reviewed the four removed patches at 1b63c9cf7eac827224e7594c2d3f4be3bcf28d0e against the v1.29.0 source and its pinned Mbed TLS submodule. **I cannot confirm that all four can safely be dropped: the cross-compilation fix still needs to be retained or replaced.**

1. **`fix-cross-compilation.patch`: still needed (or equivalent changes).** The [v1.29.0 Unix Makefile](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/ports/unix/Makefile#L40-L41) still assigns `UNAME_S := $(shell uname -s)`, and its libusb/libffi probes still invoke unprefixed `pkg-config` ([lines 169–203](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/ports/unix/Makefile#L169-L203)). Removing this patch removes the `@UNAME_S@` / `@PKG_CONFIG@` placeholders, so the retained `postPatch` substitutions silently do nothing. Cross builds consequently use the build machine's OS and do not invoke Nix's target-prefixed pkg-config wrapper. A successful native x86_64-linux build does not cover this. Please refresh the patch, or replace these expressions directly using checked substitutions (and/or appropriate make variables). The old patch fails to apply because its context changed; its functionality is not upstream.

2. **`fix-mpy-cross-path.patch`: redundant for the current derivation, but not upstreamed.** [`_find_mpy_cross_binary()`](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/mpy-cross/mpy_cross/__init__.py#L64-L67) still ignores the `MPY_CROSS` environment variable; this patch actually still passes `git apply --check`. However, the derivation builds the native executable at `mpy-cross/build/mpy-cross` and exports that same path, which is already the upstream default. Moreover, [`makemanifest.py`](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/tools/makemanifest.py#L182-L186) uses that path by default, supports `MICROPY_MPYCROSS`, and passes its selected path explicitly to `mpy_cross.compile()`. Dropping the patch is reasonable for this build; the now-ineffective `MPY_CROSS` export should also be cleaned up or changed to `MICROPY_MPYCROSS` if an explicit override is desired.

3. **Mbed TLS GCC 14 workaround: superseded upstream.** The pinned submodule is `0bebf8b8c7f07abe3571ded48a11aa907a1ffb20` (Mbed TLS 3.6.6). Its [`mbedtls_xor()`](https://github.com/Mbed-TLS/mbedtls/blob/0bebf8b8c7f07abe3571ded48a11aa907a1ffb20/library/common.h#L217-L240) includes a GCC-specific constant-size early return that addresses the problematic tail loop. This comes from [292b96c0, “Avoid invalid gcc 14.3 warning about array bounds in mbedtls_xor”](https://github.com/Mbed-TLS/mbedtls/commit/292b96c0a69016a6d99ce324837a9e96d59e21f6), also documented in the [submodule changelog](https://github.com/Mbed-TLS/mbedtls/blob/0bebf8b8c7f07abe3571ded48a11aa907a1ffb20/ChangeLog#L74-L77). This supports removing the downstream workaround; I have not independently validated an ARM/GCC build.

4. **CVE-2026-1998 patch: included upstream, safe to remove.** Commit `570744d06c5ba9dba59b4c3f432ca4f0abd396b6` is an ancestor of v1.29.0 ([comparison](https://github.com/micropython/micropython/compare/570744d06c5ba9dba59b4c3f432ca4f0abd396b6...v1.29.0)). The tag contains both the corrected [`mp_import_all()` handling](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/py/runtime.c#L1599-L1633) and its [`import_star_nonmodule.py` regression test](https://github.com/micropython/micropython/blob/0fd6c573ea815774668bbb16b8e197c8822368b2/tests/basics/import_star_nonmodule.py).

Validation: source inspection, patch applicability checks, GitHub commit ancestry, and targeted Python assertions confirming the missing substitution placeholders and the mpy-cross default/environment behavior. No full Nix build or cross-build was performed for this review. The unused `fetchpatch` argument can also be removed once the patch list is finalized.

Disclosure: this review was generated and posted using OpenAI Codex (GPT-6 Astra), at the requesting user's direction.
