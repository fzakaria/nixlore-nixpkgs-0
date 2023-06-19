From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] release-notes: top-level nixos-version.json file and nixos-version option
Date: Mon, 19 Jun 2023 10:28:40 +0000
Message-ID: <238557.patch.c60ed09f79d3@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557/commits/c60ed09f79d39f0fb6fd0779c789f9e8cbaff4bc
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2311.section.md | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
index 29ee2ec5aa61..bd3ff8deb224 100644
--- a/nixos/doc/manual/release-notes/rl-2311.section.md
+++ b/nixos/doc/manual/release-notes/rl-2311.section.md
@@ -112,6 +112,13 @@ The module update takes care of the new config syntax and the data itself (user
 
 - `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
 
+- A new top-level file was added to the NixOS system closure, `nixos-version.json`, containing the information displayed by the `nixos-version` script.
+  This file can be used by external tooling to discover version information regarding the NixOS system closure.
+  In addition, a new option, `system.installerTools.nixos-version.selfContained` was added.
+  When this option is set to `false`, the `nixos-version` script will no longer contain hard-coded version info but will instead display the information contained in `/run/current-system/nixos-version.json`.
+  By doing so, `nixos-version` becomes a static script without hard-coded values and thus we avoid changing the system path on every nixpkgs version bump, thereby reducing the amount of derivations that need to be rebuilt.
+  This option currently defaults to `true`, leading to the old behaviour with the version info hard-coded in the `nixos-version` script, but this default may be changed in the future.
+
 ## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}
 
 - The `qemu-vm.nix` module by default now identifies block devices via
