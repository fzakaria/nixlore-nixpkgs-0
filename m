From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python3Packages.python-matter-server: take PAA certs from home-assistant-chip-wheels
Date: Thu, 18 Dec 2025 14:21:47 +0000
Message-ID: <472040.patch.4dcbc23deed8@nixpkgs.nixlore.dev>
In-Reply-To: <472040@nixpkgs.nixlore.dev>
References: <472040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472040/commits/4dcbc23deed8d310e5203ee627ada3642ad1320f
X-GitHub-Login: Guruk13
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
