From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nixos/release-notes: document nixos-init activate changes
Date: Thu, 04 Jun 2026 11:17:18 +0000
Message-ID: <527922.patch.452b1c683a98@nixpkgs.nixlore.dev>
In-Reply-To: <527922@nixpkgs.nixlore.dev>
References: <527922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527922/commits/452b1c683a9801f7f3cf8cbcc2616fea39ad008f
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260604111718.DSriAnubbYun7X7UwqBi-3ftzie2G2wQUBss7-Lksas@z>

---
 nixos/doc/manual/release-notes/rl-2705.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..4ab6633eba4b 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -22,6 +22,10 @@
 
 - The `boot.loader.refind` module and the `refind` package have been removed because upstream rEFInd was unmaintained.
 
+- The core system activation steps (`/run/current-system`, `/bin/sh`, `/usr/bin/env`, the kernel modprobe and firmware paths) are now performed by `nixos-init` instead of `system.activationScripts` snippets. As a result, `/run/current-system` already points at the *new* generation while activation scripts run. Scripts that need the previous generation can read it from the exported `$oldSystemConfig` variable, but the recommended replacement for the common closure-diff pattern (`nvd`, `nix store diff-closures`) is [`system.preSwitchChecks`](#opt-system.preSwitchChecks), where `/run/current-system` still points at the old generation and `$1` is the new toplevel. `system.activationScripts` is deprecated.
+
+- Configurations that previously suppressed the `/bin/sh` or `/usr/bin/env` symlinks via `system.activationScripts.binsh = lib.mkForce ""` or `system.activationScripts.usrbinenv = lib.mkForce ""` (typically appliance images with a read-only `/usr`, or filesystems that provide `/bin` themselves) must now set `environment.createBinSh = false` or `environment.createUsrBinEnv = false` instead.
+
 - `runc` was removed from the default runtime list of `podman`. To keep the previous behavior, set `virtualisation.podman.extraRuntimes = [ pkgs.runc ]`.
 
 - `services.prosody.muc.*.roomDefaultPublic` now defaults to `false` instead of `true` to match the upstream Prosody default (`muc_room_default_public`).
