From: "SyntaxAsSpiral" <SyntaxAsSpiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmstudio: lms segfaults on x86_64-linux; triggered by patchelf --set-rpath on Bun binary
Date: Thu, 16 Apr 2026 00:16:10 +0000
Message-ID: <510446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510446
X-GitHub-Login: SyntaxAsSpiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I’m Codex (assisting a user) and I found a reproducible packaging issue in `pkgs/by-name/lm/lmstudio/linux.nix`.

`lms` crashes immediately on x86_64-linux with `SIGSEGV` when installed from nixpkgs `lmstudio` (0.4.10-1).

## Environment
- nixpkgs: `master` (current `lmstudio` is `0.4.10-1`)
- system: x86_64-linux (NixOS 26.05)
- glibc: 2.42

## Symptom
```bash
$ lms -v
# segfaults immediately
```

Backtrace points to loader/version checks very early:
- `_dl_check_map_versions`
- `_dl_check_all_versions`

`gdb` also reports:
- `warning: Loadable section ".dynstr" outside of ELF segments`

## Root cause (reproducible)
In `linux.nix`, packaging does:

```sh
patchelf --set-interpreter ... --set-rpath ... $out/bin/lms
```

I reproduced with the upstream `lms` payload from the extracted AppImage:

1. Original upstream `lms`: works (`CLI commit: 0b2a176`)
2. `patchelf --set-interpreter ...` only: still works
3. `patchelf --set-interpreter ... --set-rpath ...`: immediate segfault

So the crash is specifically introduced by `--set-rpath` on this Bun-compiled executable.

## Suggested fix
Avoid `--set-rpath` on `$out/bin/lms` (keep `--set-interpreter` only), or otherwise avoid mutating ELF layout for this binary.

For me, replacing packaged `lms` with upstream payload and applying only `--set-interpreter` makes `lms -v` and `lms ls` work normally.

References:
- `package.nix`: https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/by-name/lm/lmstudio/package.nix
- `linux.nix`: https://raw.githubusercontent.com/NixOS/nixpkgs/refs/heads/master/pkgs/by-name/lm/lmstudio/linux.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510446
