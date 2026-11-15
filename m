From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] opencascade-occt_8: init at 8.0.1
Date: Sun, 15 Nov 2026 09:22:46 +0000
Message-ID: <588520.patch.50fbeecf103b@nixpkgs.nixlore.dev>
In-Reply-To: <588520@nixpkgs.nixlore.dev>
References: <588520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588520/commits/50fbeecf103b0a7643d060fd99ec6f29251282bf
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCCT 8 is an API-breaking major release, so add it as a versioned
variant next to opencascade-occt_7_6 instead of bumping the default
opencascade-occt (7.9.3), which FreeCAD, KiCad, vtk etc. build against.

Includes the BRepMesh seam-pcurve fix from
https://github.com/Open-Cascade-SAS/OCCT/pull/1605 (fixes
https://github.com/Open-Cascade-SAS/OCCT/issues/572, a regression since
7.7.0 that leaves some cone faces untriangulated); OrcaSlicer ships the
same fix for its bundled OCCT.

Needed by orca-slicer 2.5.0.
---
 pkgs/by-name/op/opencascade-occt/package.nix |  3 +++
 pkgs/top-level/all-packages.nix              | 19 +++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index e01148ddb6ef..a2a4ae82cf3c 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -89,4 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
+
+  strictDeps = true;
+  __structuredAttrs = true;
 })
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b5406ecd46e8..c62cae870dd7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5831,6 +5831,25 @@ with pkgs;
     };
   };
 
+  opencascade-occt_8 = opencascade-occt.overrideAttrs (old: {
+    version = "8.0.1";
+    src = fetchFromGitHub {
+      owner = "Open-Cascade-SAS";
+      repo = "OCCT";
+      tag = "V8_0_1";
+      hash = "sha256-QgSfrWc6qxbiHBapyGa9+ixRi/dOXqMox8U2f+tCH8o=";
+    };
+    patches = old.patches ++ [
+      # Fix cone faces left untriangulated when the seam pcurve is tilted (regression since 7.7.0)
+      # https://github.com/Open-Cascade-SAS/OCCT/pull/1605
+      (fetchpatch {
+        url = "https://github.com/Open-Cascade-SAS/OCCT/commit/660d4edbefec92fb5a0a801d507384c37e28573f.patch";
+        includes = [ "src/ModelingAlgorithms/TKMesh/BRepMesh/*" ];
+        hash = "sha256-rEuM5p5rQUIjovXlVIBeVPjv91SQU+N0y367AgIUjcw=";
+      })
+    ];
+  });
+
   opencv4 = callPackage ../development/libraries/opencv/4.x.nix {
     pythonPackages = python3Packages;
     # TODO: LTO does not work.
