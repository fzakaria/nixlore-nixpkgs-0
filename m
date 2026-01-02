From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Reapply "nixos/auto-upgrade: fix for systems without initrd/kernel"
Date: Fri, 02 Jan 2026 20:31:54 +0000
Message-ID: <476361.patch.881f11d331c0@nixpkgs.nixlore.dev>
In-Reply-To: <476361@nixpkgs.nixlore.dev>
References: <476361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476361/commits/881f11d331c05ef4ed74804eb16a11c266969b38
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f1cc65ea73af53e61cef8801b8b7f8f8243b6a6e.
---
 nixos/modules/tasks/auto-upgrade.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index b6bc042c3963..283249bcd27a 100644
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
