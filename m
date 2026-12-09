From: "vincent-j-zimmer" <vincent-j-zimmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/apparmor: make apparmor-utils optional
Date: Wed, 09 Dec 2026 22:20:58 +0000
Message-ID: <600054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600054
X-GitHub-Login: vincent-j-zimmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling `security.apparmor` always installs `apparmor-utils`. Those are the Python profiling tools (`aa-logprof`, `aa-genprof`, `aa-enforce`, ...), and they bring in Python and, through the capability table, the kernel headers. On appliance and embedded systems that only load policies, they are most of AppArmor's closure cost.

The module needs only one program from that package at runtime: `aa-remove-unknown`, which `apparmor.service` runs on reload. That is a shell script that sources `rc.apparmor.functions` from `apparmor-init`.

- `apparmor-init`: also install `aa-remove-unknown` (from `utils/`, same source tarball), with its `rc.apparmor.functions` path and `gawk` wrapped as before.
- `apparmor-utils`: `bin/aa-remove-unknown` is now a symlink to the `apparmor-init` one, so the command still works for anyone who uses it from there.
- `nixos/apparmor`: `ExecReload` uses `aa-remove-unknown` from `apparmor-init`. There's a new `security.apparmor.utils.enable` option, which defaults to `true`, so nothing changes by default. Turning it off leaves `apparmor-utils` out of `environment.systemPackages`, along with the `aa-logprof` configuration (`/etc/apparmor/{apparmor.conf,severity.db,logprof.conf}`). `aa-status` (from `apparmor-bin-utils`) stays.
- `nixosTests.apparmor`: a second node with `utils.enable = false`. Both nodes check that a reload unloads a profile not in `/etc/apparmor.d` and keeps the configured ones, and that the tools are present or absent as configured.

## Things done

- [x] Tested via `nixosTests.apparmor` (x86_64-linux): passes, including the new reload and `utils.enable = false` subtests.
- Closure of a minimal x86_64 system with `security.apparmor.enable`: 1116 MiB / 672 paths with the default, 1043 MiB / 641 paths with `utils.enable = false`.
- [x] Built `apparmor-init`, `apparmor-utils`, `apparmor-profiles` on x86_64-linux
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/600054
base-commit: 1fce7b4c5c9991bbb34b1e1f67aec29770663042
