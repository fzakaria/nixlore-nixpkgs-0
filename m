From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/30] rPackages.buildRPackage: enable strictDeps
Date: Wed, 12 Aug 2026 22:45:59 +0000
Message-ID: <552051.patch.e34a43b2fa69@nixpkgs.nixlore.dev>
In-Reply-To: <552051@nixpkgs.nixlore.dev>
References: <552051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552051/commits/e34a43b2fa699a202304e4afd68b9144553a2417
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/generic-builder.nix | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/generic-builder.nix b/pkgs/development/r-modules/generic-builder.nix
index d96f280874ab..08ba00443f95 100644
--- a/pkgs/development/r-modules/generic-builder.nix
+++ b/pkgs/development/r-modules/generic-builder.nix
@@ -14,12 +14,14 @@ attrs:
 stdenv.mkDerivation (
   finalAttrs:
   {
+    strictDeps = true;
+
     name = "r-${attrs.name or "${attrs.pname}-${attrs.version}"}";
 
     requireX = false;
 
-    buildInputs =
-      (attrs.buildInputs or [ ])
+    nativeBuildInputs =
+      (attrs.nativeBuildInputs or [ ])
       ++ [
         R
         gettext
@@ -28,6 +30,16 @@ stdenv.mkDerivation (
         util-linux
         xvfb-run
       ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        gfortran
+      ];
+
+    buildInputs =
+      (attrs.buildInputs or [ ])
+      ++ [
+        R
+        gettext
+      ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         gfortran
         libiconv
@@ -94,6 +106,7 @@ stdenv.mkDerivation (
     # list of attrs that have custom logic for combining the default and the passed values
     # if not listed, the passed value will override the default value
     "name"
+    "nativeBuildInputs"
     "buildInputs"
     "env"
     "installFlags"
