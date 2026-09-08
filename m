From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape-extensions.hexmap: use tagged release, modernize
Date: Tue, 08 Sep 2026 01:41:22 +0000
Message-ID: <561120.patch.134e4b475514@nixpkgs.nixlore.dev>
In-Reply-To: <561120@nixpkgs.nixlore.dev>
References: <561120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561120/commits/134e4b475514fdf5aff92e387d38b9165c911bcc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/extensions.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/extensions.nix b/pkgs/applications/graphics/inkscape/extensions.nix
index 5c5a2f6273a1..a5414c9f8dbf 100644
--- a/pkgs/applications/graphics/inkscape/extensions.nix
+++ b/pkgs/applications/graphics/inkscape/extensions.nix
@@ -11,14 +11,17 @@
 {
   applytransforms = callPackage ./extensions/applytransforms { };
 
-  hexmap = stdenv.mkDerivation {
+  hexmap = stdenv.mkDerivation (finalAttrs: {
     pname = "hexmap";
-    version = "unstable-2023-01-26";
+    version = "3.0pre2";
+
+    strictDeps = true;
+    __structuredAttrs = true;
 
     src = fetchFromGitHub {
       owner = "lifelike";
       repo = "hexmapextension";
-      rev = "241c9512d0113e8193b7cf06b69ef2c4730b0295";
+      tag = finalAttrs.version;
       hash = "sha256-pSPAupp3xLlbODE2BGu1Xiiiu1Y6D4gG4HhZwccAZ2E=";
     };
 
@@ -41,7 +44,7 @@
       maintainers = [ lib.maintainers.raboof ];
       platforms = lib.platforms.all;
     };
-  };
+  });
   inkcut = (
     runCommand "inkcut-inkscape-plugin" { } ''
       mkdir -p $out/share/inkscape/extensions
