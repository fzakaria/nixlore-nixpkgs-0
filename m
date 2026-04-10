From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/59] octavePackages.image-acquisition: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:47 +0000
Message-ID: <508480.patch.0d95f1c56455@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/0d95f1c56455076885fe6f75a9ed3ad26239c4bb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/im/image-acquisition/package.nix  | 46 +++++++++++++++++++
 .../image-acquisition/default.nix             | 46 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 46 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/im/image-acquisition/package.nix
 delete mode 100644 pkgs/development/octave-modules/image-acquisition/default.nix

diff --git a/pkgs/development/octave-modules/by-name/im/image-acquisition/package.nix b/pkgs/development/octave-modules/by-name/im/image-acquisition/package.nix
new file mode 100644
index 000000000000..183812b174c4
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/im/image-acquisition/package.nix
@@ -0,0 +1,46 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  libv4l,
+  fltk,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "image-acquisition";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "Andy1978";
+    repo = "octave-image-acquisition";
+    tag = "image-acquisition-${version}";
+    sha256 = "sha256-vS1i0PNAyfkxuMSfm+OGvFXkpbD4H6VJrs4eb+LxYBA=";
+  };
+
+  buildInputs = [
+    fltk
+  ];
+
+  propagatedBuildInputs = [
+    libv4l
+  ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "image-acquisition-(.*)"
+    ];
+  };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/image-acquisition/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Functions to capture images from connected devices";
+    longDescription = ''
+      The Octave-forge Image Aquisition package provides functions to
+      capture images from connected devices. Currently only v4l2 is supported.
+    '';
+  };
+}
diff --git a/pkgs/development/octave-modules/image-acquisition/default.nix b/pkgs/development/octave-modules/image-acquisition/default.nix
deleted file mode 100644
index 183812b174c4..000000000000
--- a/pkgs/development/octave-modules/image-acquisition/default.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  libv4l,
-  fltk,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "image-acquisition";
-  version = "0.3.3";
-
-  src = fetchFromGitHub {
-    owner = "Andy1978";
-    repo = "octave-image-acquisition";
-    tag = "image-acquisition-${version}";
-    sha256 = "sha256-vS1i0PNAyfkxuMSfm+OGvFXkpbD4H6VJrs4eb+LxYBA=";
-  };
-
-  buildInputs = [
-    fltk
-  ];
-
-  propagatedBuildInputs = [
-    libv4l
-  ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "image-acquisition-(.*)"
-    ];
-  };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/image-acquisition/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Functions to capture images from connected devices";
-    longDescription = ''
-      The Octave-forge Image Aquisition package provides functions to
-      capture images from connected devices. Currently only v4l2 is supported.
-    '';
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index c4629b15c763..dce267c378ed 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -69,8 +69,6 @@ makeScope newScope (
         inherit (pkgs) gsl;
       };
 
-      image-acquisition = callPackage ../development/octave-modules/image-acquisition { };
-
       instrument-control = callPackage ../development/octave-modules/instrument-control { };
 
       io = callPackage ../development/octave-modules/io {
