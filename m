From: "mpatankar6" <mpatankar6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: llvmPackages.clang-tools: wrapper is a bash script with a `#!/bin/sh` shebang, losing all include paths on non-NixOS hosts
Date: Fri, 18 Sep 2026 01:22:28 +0000
Message-ID: <564400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564400
X-GitHub-Login: mpatankar6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`llvmPackages.clang-tools` wraps `clangd`, `clang-tidy` and other tools in a shell script
(`pkgs/development/compilers/llvm/common/clang-tools/wrapper`) whose job is to translate
`NIX_CFLAGS_COMPILE` into `C_INCLUDE_PATH` / `CPLUS_INCLUDE_PATH`. This is what lets these tools
find nixpkgs-provided headers, since those paths are injected by the cc-wrapper at compile time and
therefore never appear in `compile_commands.json`.

The problem is the script uses bashisms but its shebang is `#!/bin/sh`.

Until recently `patchShebangs` rewrote `/bin/sh` to a store `bash`. Since
5f99063 (PR #553112)`patchShebangs --host` can no longer resolve `sh`, so the literal
`#!/bin/sh` is reflected in the output.

On NixOS and other distros this appears harmless, because `/bin/sh`
resolves to bash. On any host where `/bin/sh` is dash, like GitHub's Ubuntu
runner, the wrapper's shell functions abort, `C_INCLUDE_PATH` is never
exported, and include paths are dropped, leading to missing headers.

LLVM versions 18–23 share `common/clang-tools/wrapper` so all of them are affected.

### Steps to reproduce

1. Create `shell.nix`:
```nix
let
  pkgs = import (fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/b1b875982b17dabde9b4a37f3e229e74913e6db3.tar.gz";
  }) { };
in
pkgs.mkShell {
  buildInputs = [ pkgs.ncurses ];
  packages = [ pkgs.llvmPackages_22.clang-tools pkgs.dash pkgs.bash ];
}
```
2. Run:
```sh
nix-shell --run '
cat > test.c <<EOF
#include <ncurses.h>
int main(void) { return 0; }
EOF
CLANG_TIDY=$(command -v clang-tidy)
echo "shebang: $(head -1 "$CLANG_TIDY")"
echo "=== bash ==="
bash "$CLANG_TIDY" "--checks=bugprone-*" test.c --
echo "=== dash ==="
dash "$CLANG_TIDY" "--checks=bugprone-*" test.c --
'
```
`ncurses.h` is reachable only via `NIX_CFLAGS_COMPILE`, so it resolves under bash and not under dash.

### Expected behaviour

The wrapper works for what the shebang specifies, and resolves `NIX_CFLAGS_COMPILE` headers
identically regardless of what `/bin/sh` happens to be on the host.

To fix:
- give the wrapper an explicit bash shebang "#!/usr/bin/env bash", or
- make the script POSIX compliant

### Screenshots

_No response_

### Relevant log output
```console
shebang: #!/bin/sh
=== bash ===
10 warnings generated.
Suppressed 10 warnings (10 in non-user code).
Use -header-filter=.* or leave it as default to display errors from all non-system headers. Use -system-headers to display errors from system headers as well.
=== dash ===
/nix/store/82lxfl0n7xgxbigbbj84w73qcy4ps0i8-clang-tools-22.1.8/bin/clang-tidy: 44: [[: not found
/nix/store/82lxfl0n7xgxbigbbj84w73qcy4ps0i8-clang-tools-22.1.8/bin/clang-tidy: 44: [[: not found
/nix/store/82lxfl0n7xgxbigbbj84w73qcy4ps0i8-clang-tools-22.1.8/bin/clang-tidy: 44: [[: not found
/nix/store/82lxfl0n7xgxbigbbj84w73qcy4ps0i8-clang-tools-22.1.8/bin/clang-tidy: 5: 46: not found
/nix/store/82lxfl0n7xgxbigbbj84w73qcy4ps0i8-clang-tools-22.1.8/bin/clang-tidy: 23: 46: not found
1 error generated.
Error while processing /tmp/clang-tools-repro/test.c.
/tmp/clang-tools-repro/test.c:1:10: error: 'ncurses.h' file not found [clang-diagnostic-error]
    1 | #include <ncurses.h>
      |          ^~~~~~~~~~~
Found compiler error(s).
```
### Additional context

Hydra builds on NixOS, where `/bin/sh` is also bash. So this type of failure is
invisible to nixpkgs CI. Reproducing it requires Nix running on a non-NixOS host.

AI usage: Claude Opus 5 was used to help pin down the issue and to generate the reproduction script.
I have reviewed its work and declare myself accountable for it.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.6, NixOS, 26.11 (Zokor), 26.11.20260916.b1b8759`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/bgxq0a75z1gzy3x90x0bp6bx2ayigj1j-source`

### Notify maintainers

@Patryk27 @yshui @SFrijters

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/564400
