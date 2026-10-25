From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] x32edit,m32edit: fix launch when /lib and /lib64 don't exist on the host
Date: Sun, 25 Oct 2026 14:04:03 +0000
Message-ID: <578810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578810
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #578570

The wrapper used `bwrap --dev-bind / /` and then bound the Debian libraries onto `/lib` and `/lib64`. Because the host root is the mount base, bwrap has to create those mountpoints on the real root filesystem. Unprivileged users can't do that on systems where `/lib` and `/lib64` don't exist (the NixOS default):

    bwrap: Can't create file /lib: Permission denied

Running once as root "fixes" it because it permanently creates `/lib` on the host, which matches the report in the issue. It works on systems where something (e.g. `programs.nix-ld`) already provides `/lib64`.

Instead, let bwrap build its own tmpfs root and bind every top-level host entry except `/lib`, `/lib64` and `/usr` into it, so the mountpoints are created in the sandbox only. Top-level symlinks are recreated with `--symlink`. `/usr` is still hidden behind a tmpfs as before.

The wrapper is now written with a quoted heredoc plus `substituteInPlace`, and forwards its arguments to the wrapped binary.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Launched `x32-edit` on a system without `/lib` and `/lib64`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

cc @owobred

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578810
base-commit: a7ddf69987bb0c133b74a769f64df805e390b8de
