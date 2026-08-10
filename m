From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pwndbg: init at 2026.07.29
Date: Mon, 10 Aug 2026 01:15:22 +0000
Message-ID: <550965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550965
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds `pwndbg`, the GDB plug-in for exploit development and reverse engineering, under the by-name layout at `pkgs/by-name/pw/pwndbg`.

pwndbg is a Python plug-in loaded into GDB rather than a standalone application. The derivation wraps nixpkgs `gdb` so its embedded Python loads pwndbg from a `python3.withPackages` environment, launching `gdb --nx --quiet --command=<gdbinit.py>`. With no `.pwndbg_root` sentinel next to the shipped `share/pwndbg/gdbinit.py`, pwndbg takes its "system installation" load path and skips the venv bootstrap, importing straight off `PYTHONPATH`.

Three runtime dependencies are not in nixpkgs and are built inline in the same file:

- `capstone6pwndbg` (6.0.0a9): pwndbg 2026.x hard-imports the capstone v6 fork under this distribution name; nixpkgs' `capstone` is 5.x and imports as `capstone`, so it cannot satisfy the import. Built from sdist, its setup.py drives cmake to compile the bundled v6 engine (verified: `cs_version() == (6, 0, 1536)`, disassembles correctly).
- `niche-elf` (0.3.6): small pure-python ELF helper, hard-imported by the decompiler integration and `klookup`.
- `pt` (gdb-pt-dump): hard-imported by `pwndbg.aglib.qemu` for page-table walking of qemu-system targets. Upstream pins an exact git rev, which is what is used here.

Upstream's own pinned GDB wheel, `uv`, and the remaining optional-command deps (`ziglang`, `decomp2dbg`, `jpype1`) are dropped via `pythonRemoveDeps`; GDB comes from nixpkgs and those optional commands degrade gracefully.

## Things done

- Built on x86_64-linux (`nix-build -A pwndbg`), clean.
- Smoke-tested the binary: `echo quit | result/bin/pwndbg` loads 199 pwndbg commands and 12 GDB functions with no import errors; `version` reports pwndbg 2026.07.29 on GDB 17.1.
- Verified the capstone v6 engine actually builds and disassembles.
- `meta` filled: description, homepage, changelog, `license = mit`, `mainProgram = "pwndbg"`, `platforms = linux`, maintainer.
- Formatted with nixfmt (RFC style), no diff.

- [x] Built on platform(s)
  - [x] x86_64-linux
- [ ] For non-Linux: macOS not applicable (`platforms = linux`; pwndbg's macOS story is LLDB-based and out of scope here)
- [x] Tested, as applicable: package builds and the binary launches and loads fully
- [x] Ran `nixfmt` on all changed files
- [x] Added a release note if relevant: not applicable for a new leaf package

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550965
base-commit: a702576a072df78cf113abca5e67c0c76d27af45
