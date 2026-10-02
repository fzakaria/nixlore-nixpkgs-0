From: "curoky" <curoky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] radare2: fix static build
Date: Fri, 02 Oct 2026 17:08:47 +0000
Message-ID: <569515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569515
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

radare2's bundled sdb subproject unconditionally creates a shared library even
when Meson is configured with `default_library=static`. With `pkgsStatic`, this
tries to link non-PIC musl objects into `libsdb.so` and fails with:

    relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object

Make the sdb target honor static mode and use the resulting static target for
linking and pkg-config metadata. In radare2, skip copying and installing the
shared sdb library when building statically. The existing shared, both-library,
and UEFI behavior is preserved.

This is a vendored source-level fix split between radare2 and its bundled sdb
subproject. It should be removed once corresponding fixes are available in
upstream releases.

`nixpkgs-review rev HEAD` reported eight successful packages: radare2,
python313Packages.r2pipe, python314Packages.r2pipe, iaito, quark-engine, jadx,
apkleaks, and diffoscope. mobsf was blocked by an unrelated current failure in
semgrep: semgrep requires `pyjwt~=2.13.0`, while nixpkgs provides 2.14.0.

Automation disclosure: I used TraeCode with GPT-5 to investigate the failure,
develop the source patch, run validation, and draft this contribution. I
manually reviewed and understand the resulting changes and validation limits.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [x] Ran `nixpkgs-review` on this PR, with the unrelated mobsf failure described above.
- [ ] Tested basic functionality of all binary files.
  - The main `r2` executable was smoke-tested against `/bin/true`.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, and other applicable guidance.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569515
base-commit: 42d2e0ff849147928d53597d6cb46fa6c4ac9949
