From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-coredump: add systemd-coredumpd
Date: Sun, 06 Dec 2026 06:33:35 +0000
Message-ID: <598220.patch.c025c931eb62@nixpkgs.nixlore.dev>
In-Reply-To: <598220@nixpkgs.nixlore.dev>
References: <598220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598220/commits/c025c931eb6247e1937f89c437bfa5a50cb981ae
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd 262 added the systemd-coredumpd service, which uses the kernel's
coredump socket (Linux 6.19 or later).
---
 nixos/modules/system/boot/systemd/coredump.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 2241876baf7f..99b37c0ae497 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -51,8 +51,12 @@ in
       systemd.additionalUpstreamSystemUnits = [
         "systemd-coredump.socket"
         "systemd-coredump@.service"
+        "systemd-coredump-register.service"
+        "systemd-coredumpd.service"
       ];
 
+      systemd.services.systemd-coredumpd.wantedBy = [ "sysinit.target" ];
+
       environment.etc = {
         "systemd/coredump.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
 
