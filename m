From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/auto-upgrade: fix for systems without initrd/kernel
Date: Fri, 02 Jan 2026 18:01:58 +0000
Message-ID: <476316.patch.55ae32b36170@nixpkgs.nixlore.dev>
In-Reply-To: <476316@nixpkgs.nixlore.dev>
References: <476316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476316/commits/55ae32b36170b7cfc124ff1231f7289bdce2ecfe
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. containers
---
 nixos/modules/tasks/auto-upgrade.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 8bb445db9352..c2e314817a28 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -123,8 +123,8 @@ in
         '';
         defaultText = lib.literalExpression ''
           [
-            config.system.build.initialRamdisk
-            config.system.build.kernel
+            (config.system.build.initialRamdisk or null)
+            (config.system.build.kernel or null)
             config.hardware.firmware
             (pkgs.writeTextFile {
               name = "kernel-params";
@@ -223,8 +223,8 @@ in
     {
       system = {
         autoUpgrade.rebootTriggers = [
-          config.system.build.initialRamdisk
-          config.system.build.kernel
+          (config.system.build.initialRamdisk or null)
+          (config.system.build.kernel or null)
           config.hardware.firmware
           (pkgs.writeTextFile {
             name = "kernel-params";
