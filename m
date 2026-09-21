From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mangojuice: 0.8.9 -> 1.0.0
Date: Mon, 21 Sep 2026 13:23:20 +0000
Message-ID: <565548.patch.4b126cb284df@nixpkgs.nixlore.dev>
In-Reply-To: <565548@nixpkgs.nixlore.dev>
References: <565548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565548/commits/4b126cb284dfe1f38493e180ba5538bcb0f49ac4
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch | 12 +++++++++---
 pkgs/by-name/ma/mangojuice/package.nix             |  6 +++---
 2 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
index 8581d992b133..f7a1d86d5e7e 100644
--- a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
+++ b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
@@ -1,12 +1,18 @@
 diff --git a/src/mangojuice.vala b/src/mangojuice.vala
-index 8c2cbef..46e7f73 100644
+index 85071ba..e5607c1 100644
 --- a/src/mangojuice.vala
 +++ b/src/mangojuice.vala
-@@ -2566,7 +2566,7 @@ public class MangoJuice : Adw.Application {
+@@ -3124,13 +3124,7 @@ public class MangoJuice : Adw.Application {
      }
  
      async bool check_vkbasalt_installed_async () {
--        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so", "/usr/lib64/vkbasalt/libvkbasalt.so" };
+-        string[] paths = {
+-            "/usr/lib/libvkbasalt.so",
+-            "/usr/lib/x86_64-linux-gnu/libvkbasalt.so",
+-            "/usr/lib/x86_64-linux-gnu/vkbasalt/libvkbasalt.so",
+-            "/usr/local/lib/libvkbasalt.so",
+-            "/usr/lib64/vkbasalt/libvkbasalt.so"
+-        };
 +        string[] paths = { "@vkbasalt@" };
          foreach (var path in paths) {
              if (FileUtils.test (path, FileTest.EXISTS)) {
diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 85baeb2c27be..4590b121c073 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -25,13 +25,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangojuice";
-  version = "0.8.9";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "radiolamp";
     repo = "mangojuice";
     tag = finalAttrs.version;
-    hash = "sha256-jlSEPUo2Y84xyIRmUdsIBYzZo7a8wQFOnRbb7oOPeok=";
+    hash = "sha256-DX8acRnHiKtrytZJBiAPUMRZGYtPwBFI0WOqmIWAED4=";
   };
 
   patches = [
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Convenient alternative to GOverlay for setting up MangoHud";
     homepage = "https://github.com/radiolamp/mangojuice";
     changelog = "https://github.com/radiolamp/mangojuice/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       pluiedev
