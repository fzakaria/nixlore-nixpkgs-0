From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jetbrains.*: switch binary IDEs to use jdk-no-jcef
Date: Tue, 11 Aug 2026 00:33:22 +0000
Message-ID: <551316.patch.6781c2fe927e@nixpkgs.nixlore.dev>
In-Reply-To: <551316@nixpkgs.nixlore.dev>
References: <551316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551316/commits/6781c2fe927ee6085c2bd95808c2a39f123e8727
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eadd6f50ffdfa3dca52328e43068ec13d63fdfa3)
---
 .../editors/jetbrains/default.nix             | 20 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  1 -
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index ec5d516e4874..0d004327ea5b 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -5,18 +5,28 @@
   callPackage,
 
   python3,
+  jetbrains,
 
-  jdk,
   vmopts ? null,
   forceWayland ? false,
 }:
 
 let
-  mkJetBrainsProduct = callPackage ./builder/default.nix { inherit jdk forceWayland vmopts; };
-  mkJetBrainsSource = callPackage ./source/build.nix { };
+  jetbrainsBuilder =
+    jdk:
+    callPackage ./builder/default.nix {
+      inherit jdk forceWayland vmopts;
+    };
 
   mkSrcIde =
-    path: extras: callPackage path ({ inherit mkJetBrainsProduct mkJetBrainsSource; } // extras);
+    path: extras:
+    callPackage path (
+      {
+        mkJetBrainsProduct = jetbrainsBuilder jetbrains.jdk;
+        mkJetBrainsSource = callPackage ./source/build.nix { };
+      }
+      // extras
+    );
 
   _idea-oss = mkSrcIde ./ides/idea-oss.nix { };
 
@@ -25,7 +35,7 @@ let
     path: extras:
     callPackage path (
       {
-        inherit mkJetBrainsProduct;
+        mkJetBrainsProduct = jetbrainsBuilder jetbrains.jdk-no-jcef;
         libdbm = _idea-oss.libdbm;
         fsnotifier = _idea-oss.fsnotifier;
       }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eab29e73817..16d773b342b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9162,7 +9162,6 @@ with pkgs;
     recurseIntoAttrs (
       callPackages ../applications/editors/jetbrains {
         vmopts = config.jetbrains.vmopts or null;
-        jdk = jetbrains.jdk;
       }
     )
     // {
