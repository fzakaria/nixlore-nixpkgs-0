From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-boot: add cfg.extraPreInstallCommands
Date: Mon, 26 Jan 2026 19:01:36 +0000
Message-ID: <484119.patch.3508bb6d3848@nixpkgs.nixlore.dev>
In-Reply-To: <484119@nixpkgs.nixlore.dev>
References: <484119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484119/commits/3508bb6d3848f069ad43be9fe71908e97a249a4c
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One some devices (e.g. Android phones running NixOS with U-Boot for the
UEFI environment) extra commands are needed to successfully install
systemd-boot.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 .../boot/loader/systemd-boot/systemd-boot.nix     | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
index 28ba374272f3..4df445ce6c7c 100644
--- a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
+++ b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
@@ -103,6 +103,7 @@ let
   finalSystemdBootBuilder = pkgs.writeScript "install-systemd-boot.sh" ''
     #!${pkgs.runtimeShell}
     set -euo pipefail
+    ${cfg.extraPreInstallCommands}
     ${systemdBootBuilder}/bin/systemd-boot "$@"
     ${cfg.extraInstallCommands}
   '';
@@ -252,6 +253,20 @@ in
       '';
     };
 
+    extraPreInstallCommands = mkOption {
+      default = "";
+      example = ''
+        export SYSTEMD_RELAX_ESP_CHECKS=1
+        export SYSTEMD_RELAX_XBOOTLDR_CHECKS=1
+      '';
+      type = types.lines;
+      description = ''
+        Additional shell commands inserted in the bootloader installer
+        script before calling `bootctl`. It can be used at pass extra
+        environment variables to `bootctl` or to prepare the ESP.
+      '';
+    };
+
     extraInstallCommands = mkOption {
       default = "";
       example = ''
