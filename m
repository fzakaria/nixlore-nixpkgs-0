From: "Scott Stephens" <stephens.js@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/14] nixos/tpm2: start tpm2-abrmd after dev-tpm0.device
Date: Thu, 04 Sep 2025 21:31:10 +0000
Message-ID: <440251.patch.058f41488ebf@nixpkgs.nixlore.dev>
In-Reply-To: <440251@nixpkgs.nixlore.dev>
References: <440251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440251/commits/058f41488ebfe995d4c7ee62e6aade272ab72e7f
X-GitHub-Login: scottstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tpm2-abrmd can't start up until /dev/tpm0 has been created and its
udev rules applied. This prevents a failure on startup by waiting
for that to happen.
---
 nixos/modules/security/tpm2.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/tpm2.nix b/nixos/modules/security/tpm2.nix
index a0dfb9534816..1c274842beec 100644
--- a/nixos/modules/security/tpm2.nix
+++ b/nixos/modules/security/tpm2.nix
@@ -331,8 +331,14 @@ in
 
       (lib.mkIf cfg.abrmd.enable {
         systemd.services."tpm2-abrmd" = {
-          wants = [ "tpm2-udev-trigger.service" ];
-          after = [ "tpm2-udev-trigger.service" ];
+          wants = [
+            "tpm2-udev-trigger.service"
+            "dev-tpm0.device"
+          ];
+          after = [
+            "tpm2-udev-trigger.service"
+            "dev-tpm0.device"
+          ];
           wantedBy = [ "multi-user.target" ];
           serviceConfig = {
             Type = "dbus";
