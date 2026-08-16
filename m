From: "sehHeiden" <sehHeiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bazecor: 1.10.0, udevadm in FHS sandbox, fix udev-check workaround for 1.10.0
Date: Sun, 16 Aug 2026 20:51:22 +0000
Message-ID: <553434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553434
X-GitHub-Login: sehHeiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**bazecor 1.10.0 + FHS-Sandbox-Fix**

3 independent small fixes, verified by a local build of `pkgs.bazecor`:

1. **Version bump 1.9.0 → 1.10.0** with updated SRI hash.
2. **udevadm in the FHS sandbox** — Bazecor's device enumeration ("find keyboard") spawns bare `udevadm`; inside the `buildFHSEnv` sandbox that fails with `spawn udevadm ENOENT` and neither Dygma Boost nor Raise is detected at all. Adding `pkgs.systemdMinimal` to `extraPkgs` puts udevadm into the sandbox `/bin` (already verified: `$rootfs/bin/udevadm` exists in the built output). This is the fix that makes Bazecor usable on non-NixOS hosts.
3. **Update checkUdev bypass for the 1.10.0 refactor** — the issue #370 workaround substitutes the `checkUdev` implementation with `()=>{return 1}`. In 1.10.0 Dygma refactored this function (it now reads file `f` and compares to rules text `h`, previously the other way around), so the old pattern matched nothing and the build failed with `ERROR: pattern ... doesn't match anything in file .../index.js`. The new pattern matches the 1.10.0 source; the bypass is still required because the udev-rules file is never at the location the app checks inside the sandbox.

**Test instructions:** local build of `pkgs.bazecor`, launched on niri (Wayland): keyboard detection works, config editor opens.

cc maintainers: @gcleroux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553434
base-commit: 10b9aaf0e415f9816de7def53d37c0d78e747ff5
