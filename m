From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "nixos/auto-upgrade: fix for systems without initrd/kernel"
Date: Fri, 02 Jan 2026 18:17:42 +0000
Message-ID: <476320.patch.f1cc65ea73af@nixpkgs.nixlore.dev>
In-Reply-To: <476320@nixpkgs.nixlore.dev>
References: <476320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476320/commits/f1cc65ea73af53e61cef8801b8b7f8f8243b6a6e
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c2e314817a28..8bb445db9352 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -123,8 +123,8 @@ in
         '';
         defaultText = lib.literalExpression ''
           [
-            (config.system.build.initialRamdisk or null)
-            (config.system.build.kernel or null)
+            config.system.build.initialRamdisk
+            config.system.build.kernel
             config.hardware.firmware
             (pkgs.writeTextFile {
               name = "kernel-params";
@@ -223,8 +223,8 @@ in
     {
       system = {
         autoUpgrade.rebootTriggers = [
-          (config.system.build.initialRamdisk or null)
-          (config.system.build.kernel or null)
+          config.system.build.initialRamdisk
+          config.system.build.kernel
           config.hardware.firmware
           (pkgs.writeTextFile {
             name = "kernel-params";
