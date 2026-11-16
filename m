From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc/rl-2611: document proton-vpn module addition
Date: Mon, 16 Nov 2026 19:39:47 +0000
Message-ID: <589141.patch.a3da1bd98489@nixpkgs.nixlore.dev>
In-Reply-To: <589141@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141/commits/a3da1bd9848995c3f956884b5194888bf101f9f5
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 23ec363b99c3..91ea8fe63f22 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -59,6 +59,19 @@
   Enable session startup with [programs.dux-files.systemd.enable](#opt-programs.dux-files.systemd.enable).
   Register its file-chooser portal with [programs.dux-files.portal.enable](#opt-programs.dux-files.portal.enable).
 
+- Enable [Proton VPN](#opt-programs.proton-vpn.gui.enable):
+
+  ```nix
+  {
+    programs.proton-vpn.gui.enable = true;
+  }
+  ```
+
+  The module installs the graphical application and enables NetworkManager integration for Stealth and Smart Protocol and the split tunneling daemon.
+  Set [programs.proton-vpn.protonProtocols.enable](#opt-programs.proton-vpn.protonProtocols.enable) or [programs.proton-vpn.splitTunneling.enable](#opt-programs.proton-vpn.splitTunneling.enable) to `false` to disable either feature.
+  Enable [programs.proton-vpn.cli.enable](#opt-programs.proton-vpn.cli.enable) to install the command-line application alongside the GUI or on its own.
+  CLI-only configurations disable both features because the CLI does not support them.
+
 - [openbao-agent](https://openbao.org/docs/agent-and-proxy/agent/), a client daemon that authenticates to OpenBao and renders secrets to files via templates. Available as [services.openbao-agent](#opt-services.openbao-agent.instances).
 
 - [bootvine](https://codeberg.org/wvhulle/bootvine), a boot animation that shows systemd jobs at boot and shutdown as a live dependency tree on the console, similar to nix-output-monitor. Available as [services.bootvine](#opt-services.bootvine.enable).
