From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/59] octavePackages.dicom: migrate to by-name
Date: Fri, 10 Apr 2026 00:40:34 +0000
Message-ID: <508480.patch.d90349d0c004@nixpkgs.nixlore.dev>
In-Reply-To: <508480@nixpkgs.nixlore.dev>
References: <508480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508480/commits/d90349d0c004d0cc6ca8e693f7cef74555a8a9e4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/di/dicom/package.nix              | 52 +++++++++++++++++++
 .../octave-modules/dicom/default.nix          | 52 -------------------
 pkgs/top-level/octave-packages.nix            |  2 -
 3 files changed, 52 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/development/octave-modules/by-name/di/dicom/package.nix
 delete mode 100644 pkgs/development/octave-modules/dicom/default.nix

diff --git a/pkgs/development/octave-modules/by-name/di/dicom/package.nix b/pkgs/development/octave-modules/by-name/di/dicom/package.nix
new file mode 100644
index 000000000000..16892b5d61fe
--- /dev/null
+++ b/pkgs/development/octave-modules/by-name/di/dicom/package.nix
@@ -0,0 +1,52 @@
+{
+  buildOctavePackage,
+  lib,
+  fetchFromGitHub,
+  gdcm,
+  autoreconfHook,
+  pkg-config,
+  cmake,
+  nix-update-script,
+}:
+
+buildOctavePackage rec {
+  pname = "dicom";
+  version = "0.7.2";
+
+  src = fetchFromGitHub {
+    owner = "gnu-octave";
+    repo = "octave-dicom";
+    tag = "release-${version}";
+    sha256 = "sha256-6FcHxNUOTvSzYqknD89G3IyKVQs/dH+heoA/5Sx4lyg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    autoreconfHook
+    cmake
+  ];
+
+  propagatedBuildInputs = [
+    gdcm
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  preAutoreconf = ''
+    pushd src
+    # Removed these so autoreconf actually fires for our environment.
+    rm config.*
+  '';
+  postAutoreconf = ''
+    popd
+  '';
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
+
+  meta = {
+    homepage = "https://gnu-octave.github.io/packages/dicom/";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ ravenjoad ];
+    description = "Digital communications in medicine (DICOM) file io";
+  };
+}
diff --git a/pkgs/development/octave-modules/dicom/default.nix b/pkgs/development/octave-modules/dicom/default.nix
deleted file mode 100644
index 16892b5d61fe..000000000000
--- a/pkgs/development/octave-modules/dicom/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  buildOctavePackage,
-  lib,
-  fetchFromGitHub,
-  gdcm,
-  autoreconfHook,
-  pkg-config,
-  cmake,
-  nix-update-script,
-}:
-
-buildOctavePackage rec {
-  pname = "dicom";
-  version = "0.7.2";
-
-  src = fetchFromGitHub {
-    owner = "gnu-octave";
-    repo = "octave-dicom";
-    tag = "release-${version}";
-    sha256 = "sha256-6FcHxNUOTvSzYqknD89G3IyKVQs/dH+heoA/5Sx4lyg=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    autoreconfHook
-    cmake
-  ];
-
-  propagatedBuildInputs = [
-    gdcm
-  ];
-
-  dontUseCmakeConfigure = true;
-
-  preAutoreconf = ''
-    pushd src
-    # Removed these so autoreconf actually fires for our environment.
-    rm config.*
-  '';
-  postAutoreconf = ''
-    popd
-  '';
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=release-(.*)" ]; };
-
-  meta = {
-    homepage = "https://gnu-octave.github.io/packages/dicom/";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ravenjoad ];
-    description = "Digital communications in medicine (DICOM) file io";
-  };
-}
diff --git a/pkgs/top-level/octave-packages.nix b/pkgs/top-level/octave-packages.nix
index 7b0538d2060f..5b51f0e26995 100644
--- a/pkgs/top-level/octave-packages.nix
+++ b/pkgs/top-level/octave-packages.nix
@@ -65,8 +65,6 @@ makeScope newScope (
         writeRequiredOctavePackagesHook
         ;
 
-      dicom = callPackage ../development/octave-modules/dicom { };
-
       divand = callPackage ../development/octave-modules/divand { };
 
       doctest = callPackage ../development/octave-modules/doctest { };
