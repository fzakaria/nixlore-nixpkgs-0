From: "kai" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/coredump: add kernel coredump socket protocol support
Date: Tue, 20 Oct 2026 10:43:23 +0000
Message-ID: <576331.patch.c91cd61504d5@nixpkgs.nixlore.dev>
In-Reply-To: <576331@nixpkgs.nixlore.dev>
References: <576331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576331/commits/c91cd61504d5f830ea58bf2b746331cb55e6dae2
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd/coredump.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 2241876baf7f..d897de9c0218 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -48,10 +48,15 @@ in
   config = lib.mkMerge [
 
     (lib.mkIf cfg.enable {
-      systemd.additionalUpstreamSystemUnits = [
-        "systemd-coredump.socket"
-        "systemd-coredump@.service"
-      ];
+      systemd = {
+        additionalUpstreamSystemUnits = [
+          "systemd-coredump.socket"
+          "systemd-coredump@.service"
+          "systemd-coredump-register.service"
+          "systemd-coredumpd.service"
+        ];
+        services.systemd-coredumpd.wantedBy = [ "sysinit.target" ];
+      };
 
       environment.etc = {
         "systemd/coredump.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
