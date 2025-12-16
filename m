From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.python-matter-server: take PAA certs from home-assistant-chip-wheels
Date: Tue, 16 Dec 2025 10:13:51 +0000
Message-ID: <471313.patch.edfb9ab51b3f@nixpkgs.nixlore.dev>
In-Reply-To: <471313@nixpkgs.nixlore.dev>
References: <471313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471313/commits/edfb9ab51b3f81b6f042f73b0f91a1d6390945cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-matter-server/default.nix              | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-matter-server/default.nix b/pkgs/development/python-modules/python-matter-server/default.nix
index 25b8939309bf..e7115136791b 100644
--- a/pkgs/development/python-modules/python-matter-server/default.nix
+++ b/pkgs/development/python-modules/python-matter-server/default.nix
@@ -7,6 +7,7 @@
   replaceVars,
   buildNpmPackage,
   python,
+  home-assistant-chip-wheels,
 
   # build
   setuptools,
@@ -45,22 +46,18 @@ let
     hash = "sha256-vnI57h/aesnaDYorq1PzcMCLmV0z0ZBJvMg4Nzh1Dtc=";
   };
 
-  paaCerts = stdenvNoCC.mkDerivation rec {
+  paaCerts = stdenvNoCC.mkDerivation {
     pname = "matter-server-paa-certificates";
-    version = "1.4.0.0";
+    inherit (home-assistant-chip-wheels) version src;
 
-    src = fetchFromGitHub {
-      owner = "project-chip";
-      repo = "connectedhomeip";
-      rev = "refs/tags/v${version}";
-      hash = "sha256-uJyStkwynPCm1B2ZdnDC6IAGlh+BKGfJW7tU4tULHFo=";
-    };
+    dontConfigure = true;
+    dontBuild = true;
 
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out
-      cp $src/credentials/development/paa-root-certs/* $out/
+      cp connectedhomeip/credentials/development/paa-root-certs/* $out/
 
       runHook postInstall
     '';
