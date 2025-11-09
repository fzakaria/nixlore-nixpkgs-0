From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangojuice: 0.8.6 -> 0.8.8
Date: Sun, 09 Nov 2025 02:19:04 +0000
Message-ID: <459943.patch.55ac7778f2f4@nixpkgs.nixlore.dev>
In-Reply-To: <459943@nixpkgs.nixlore.dev>
References: <459943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459943/commits/55ac7778f2f431e1cb292fb9232b44b211bb55c2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/radiolamp/mangojuice/compare/0.8.6...0.8.8
Changelog: https://github.com/radiolamp/mangojuice/releases/tag/0.8.8
(cherry picked from commit b4634379d3350b8c59dade2fa8e0f984a1651092)
---
 pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch | 2 +-
 pkgs/by-name/ma/mangojuice/package.nix             | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
index 194574d7f86f..8581d992b133 100644
--- a/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
+++ b/pkgs/by-name/ma/mangojuice/fix-vkbasalt-path.patch
@@ -6,7 +6,7 @@ index 8c2cbef..46e7f73 100644
      }
  
      async bool check_vkbasalt_installed_async () {
--        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so" };
+-        string[] paths = { "/usr/lib/libvkbasalt.so", "/usr/lib/x86_64-linux-gnu/libvkbasalt.so", "/usr/local/lib/libvkbasalt.so", "/usr/lib64/vkbasalt/libvkbasalt.so" };
 +        string[] paths = { "@vkbasalt@" };
          foreach (var path in paths) {
              if (FileUtils.test (path, FileTest.EXISTS)) {
diff --git a/pkgs/by-name/ma/mangojuice/package.nix b/pkgs/by-name/ma/mangojuice/package.nix
index 4f98f7961fff..5372ee5cf470 100644
--- a/pkgs/by-name/ma/mangojuice/package.nix
+++ b/pkgs/by-name/ma/mangojuice/package.nix
@@ -25,13 +25,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangojuice";
-  version = "0.8.6";
+  version = "0.8.8";
 
   src = fetchFromGitHub {
     owner = "radiolamp";
     repo = "mangojuice";
     tag = finalAttrs.version;
-    hash = "sha256-EVjKO+03o8es2t2/K1QuUIhXey7+2VNF37yXiMrv4o4=";
+    hash = "sha256-M8aKS360AsgoSKCyZXdtD7SbMDvK6OgAuNoGa68NZRQ=";
   };
 
   patches = [
