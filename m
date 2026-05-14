From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: 0.8.9 -> 0.9.0
Date: Thu, 14 May 2026 19:00:50 +0000
Message-ID: <520172.patch.9bb0ab2af46c@nixpkgs.nixlore.dev>
In-Reply-To: <520172@nixpkgs.nixlore.dev>
References: <520172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520172/commits/9bb0ab2af46c0b5cc020e2d1627666f27b364d44
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch | 6 +++---
 pkgs/by-name/ma/mangojuice/package.nix             | 4 ++--
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
index 8581d992b133..ecd18238c55e 100644
--- a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
+++ b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
@@ -1,12 +1,12 @@
 diff --git a/src/mangojuice.vala b/src/mangojuice.vala
-index 8c2cbef..46e7f73 100644
+index 46e7f73..8c2cbef 100644
 --- a/src/mangojuice.vala
 +++ b/src/mangojuice.vala
-@@ -2566,7 +2566,7 @@ public class MangoJuice : Adw.Application {
+@@ -3013,7 +3013,7 @@ public class MangoJuice : Adw.Application {
      }
  
      async bool check_vkbasalt_installed_async () {
--        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so", "/usr/lib64/vkbasalt/libvkbasalt.so" };
+-        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/vkbasalt/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so", "/usr/lib64/vkbasalt/libvkbasalt.so" };
 +        string[] paths = { "@vkbasalt@" };
          foreach (var path in paths) {
              if (FileUtils.test (path, FileTest.EXISTS)) {
diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 2c664aa2506c..9425bac4418a 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -25,13 +25,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangojuice";
-  version = "0.8.9";
+  version = "0.9.0";
 
   src = fetchFromGitHub {
     owner = "radiolamp";
     repo = "mangojuice";
     tag = finalAttrs.version;
-    hash = "sha256-jlSEPUo2Y84xyIRmUdsIBYzZo7a8wQFOnRbb7oOPeok=";
+    hash = "sha256-TsdupoKVxqw295VrbgxgABAuAhJJGwx/ZsW4+vzGEG8=";
   };
 
   patches = [
