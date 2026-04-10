From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/59] octavePackages.octproj: migrate to by-name
Date: Fri, 10 Apr 2026 00:41:04 +0000
Message-ID: <508480.patch.1c8726cd7d70@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/1c8726cd7d70d01f3392cf46b5e44248af37b06e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/oc/octproj/package.nix            | 43 +++++++++++++++++++
 .../octave-modules/octproj/default.nix        | 43 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/oc/octproj/package.nix
 delete mode 100644 pkgs/development/octave-modules/octproj/default.nix

diff --git a/pkgs/development/octave-modules/by-name/oc/octproj/package.nix b/pkgs/development/octave-modules/by-name/oc/octproj/package.nix
new file mode 100644
index 000000000000..d08115321128
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/oc/octproj/package.nix
@@ -0,0 +1,43 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromBitbucket,
+  proj, # >= 6.3.0
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "octproj";
+  version = "3.1.0";
+
+  src = fetchFromBitbucket {
+    owner = "jgpallero";
+    repo = "octproj";
+    rev = "OctPROJ-${version}";
+    sha256 = "sha256-0QDlpfqFTSndUPkOslugDBM0UBKiusZwKGFuDrco7X4=";
+  };
+
+  # The sed changes below allow for the package to be compiled.
+  patchPhase = ''
+    sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
+    sed -i s/"warning(errorText)"/"warning(\"%s\", errorText)"/g src/*.cc
+  '';
+
+  propagatedBuildInputs = [
+    proj
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "OctPROJ-(.*)"
+    ];
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/octproj/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "GNU Octave bindings to PROJ library for cartographic projections and CRS transformations";
+  };
+}
diff --git a/pkgs/development/octave-modules/octproj/default.nix b/pkgs/development/octave-modules/octproj/default.nix
deleted file mode 100644
index d08115321128..000000000000
--- a/pkgs/development/octave-modules/octproj/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromBitbucket,
-  proj, # >= 6.3.0
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "octproj";
-  version = "3.1.0";
-
-  src = fetchFromBitbucket {
-    owner = "jgpallero";
-    repo = "octproj";
-    rev = "OctPROJ-${version}";
-    sha256 = "sha256-0QDlpfqFTSndUPkOslugDBM0UBKiusZwKGFuDrco7X4=";
-  };
-
-  # The sed changes below allow for the package to be compiled.
-  patchPhase = ''
-    sed -i s/"error(errorText)"/"error(\"%s\", errorText)"/g src/*.cc
-    sed -i s/"warning(errorText)"/"warning(\"%s\", errorText)"/g src/*.cc
-  '';
-
-  propagatedBuildInputs = [
-    proj
-  ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "OctPROJ-(.*)"
-    ];
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/octproj/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "GNU Octave bindings to PROJ library for cartographic projections and CRS transformations";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 1fc1f79478b8..8d7cb0fc5a2c 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -73,8 +73,6 @@ makeScope newScope (
         inherit (pkgs) netcdf;
       };
 
-      octproj = callPackage ../development/octave-modules/octproj { };
-
       optics = callPackage ../development/octave-modules/optics { };
 
       optim = callPackage ../development/octave-modules/optim { };
