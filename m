From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texlive.withPackages: use revision number for detailed version
Date: Sat, 14 Mar 2026 19:50:56 +0000
Message-ID: <499901.patch.180a6e656a7a@nixpkgs.nixlore.dev>
In-Reply-To: <499901@nixpkgs.nixlore.dev>
References: <499901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499901/commits/180a6e656a7adf2a5623f444f015718408fbeb87
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/tex/texlive/build-tex-env.nix | 22 +++++++++++++------
 .../tools/typesetting/tex/texlive/default.nix |  2 +-
 2 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
index 1de1afb649e0..021bcd119e91 100644
--- a/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
+++ b/pkgs/tools/typesetting/tex/texlive/build-tex-env.nix
@@ -3,7 +3,7 @@
   tl,
   bin,
 
-  version,
+  tlpdbVersion,
 
   lib,
   buildEnv,
@@ -49,10 +49,9 @@ lib.fix (
       args:
       (buildEnv (
         {
-          pname = name;
-          version = "${toString version.texliveYear}-unstable-${version.year}-${version.month}-${version.day}";
+          inherit pname version;
 
-          inherit (args) name paths;
+          inherit (args) paths;
         }
         // lib.optionalAttrs (args ? extraOutputsToInstall) { inherit (args) extraOutputsToInstall; }
         // lib.optionalAttrs (args ? pathsToLink) { inherit (args) pathsToLink; }
@@ -216,11 +215,20 @@ lib.fix (
       ]
     ) pkgList.bin;
 
-    name =
+    pname =
       if __combine then
-        "texlive-${__extraName}-${bin.texliveYear}${__extraVersion}" # texlive.combine: old name name
+        "texlive-${__extraName}" # texlive.combine: old name
       else
-        "texlive-${bin.texliveYear}-" + (if __formatsOf != null then "${__formatsOf.pname}-fmt" else "env");
+        "texlive";
+    version =
+      if __combine then
+        "${toString tlpdbVersion.year}${__extraVersion}" # texlive.combine: old version
+      else
+        "${toString tlpdbVersion.year}-r${toString tlpdbVersion.revision}-"
+        + (lib.optionalString tlpdbVersion.frozen "final-")
+        + (if __formatsOf != null then "${__formatsOf.pname}-fmt" else "env");
+
+    name = "${pname}-${version}";
 
     texmfdist = buildEnv' {
       name = "${name}-texmfdist";
diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
index 155c2c801983..353df3c2bbe4 100644
--- a/pkgs/tools/typesetting/tex/texlive/default.nix
+++ b/pkgs/tools/typesetting/tex/texlive/default.nix
@@ -198,7 +198,7 @@ let
   # function for creating a working environment
   buildTeXEnv = import ./build-tex-env.nix {
     inherit bin tl;
-    inherit version;
+    inherit tlpdbVersion;
     ghostscript = ghostscript_headless;
     inherit
       lib
