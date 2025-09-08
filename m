From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] speedcrunch: migrate to pkgs/by-name
Date: Mon, 08 Sep 2025 03:35:32 +0000
Message-ID: <441107.patch.e7513aca60a0@nixpkgs.nixlore.dev>
In-Reply-To: <441107@nixpkgs.nixlore.dev>
References: <441107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441107/commits/e7513aca60a0cac2ca3ded5d0a0452bd9b72ab55
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/speedcrunch/default.nix      | 50 ------------------
 pkgs/by-name/sp/speedcrunch/package.nix       | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 51 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/science/math/speedcrunch/default.nix
 create mode 100644 pkgs/by-name/sp/speedcrunch/package.nix

diff --git a/pkgs/applications/science/math/speedcrunch/default.nix b/pkgs/applications/science/math/speedcrunch/default.nix
deleted file mode 100644
index 0dde53043f80..000000000000
--- a/pkgs/applications/science/math/speedcrunch/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  stdenv,
-  mkDerivation,
-  lib,
-  fetchFromBitbucket,
-  cmake,
-  qtbase,
-  qttools,
-}:
-
-mkDerivation {
-  pname = "speedcrunch";
-  version = "unstable-2021-10-09";
-
-  src = fetchFromBitbucket {
-    owner = "heldercorreia";
-    repo = "speedcrunch";
-    rev = "74756f3438149c01e9edc3259b0f411fa319a22f";
-    sha256 = "sha256-XxQv+A5SfYXFIRK7yacxGHHne1Q93pwCGeHhchIKizU=";
-  };
-
-  buildInputs = [
-    qtbase
-    qttools
-  ];
-
-  nativeBuildInputs = [ cmake ];
-
-  preConfigure = ''
-    cd src
-  '';
-
-  meta = with lib; {
-    homepage = "http://speedcrunch.org";
-    license = licenses.gpl2Plus;
-    description = "Fast power user calculator";
-    mainProgram = "speedcrunch";
-    longDescription = ''
-      SpeedCrunch is a fast, high precision and powerful desktop calculator.
-      Among its distinctive features are a scrollable display, up to 50 decimal
-      precisions, unlimited variable storage, intelligent automatic completion
-      full keyboard-friendly and more than 15 built-in math function.
-    '';
-    maintainers = with maintainers; [
-      j0hax
-    ];
-    inherit (qtbase.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/by-name/sp/speedcrunch/package.nix b/pkgs/by-name/sp/speedcrunch/package.nix
new file mode 100644
index 000000000000..4f3b79eb1982
--- /dev/null
+++ b/pkgs/by-name/sp/speedcrunch/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromBitbucket,
+  cmake,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation {
+  pname = "speedcrunch";
+  version = "unstable-2021-10-09";
+
+  src = fetchFromBitbucket {
+    owner = "heldercorreia";
+    repo = "speedcrunch";
+    rev = "74756f3438149c01e9edc3259b0f411fa319a22f";
+    sha256 = "sha256-XxQv+A5SfYXFIRK7yacxGHHne1Q93pwCGeHhchIKizU=";
+  };
+
+  sourceRoot = "source/src";
+
+  buildInputs = with libsForQt5; [
+    qtbase
+    qttools
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ [
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    homepage = "https://speedcrunch.org";
+    license = licenses.gpl2Plus;
+    description = "Fast power user calculator";
+    mainProgram = "speedcrunch";
+    longDescription = ''
+      SpeedCrunch is a fast, high precision and powerful desktop calculator.
+      Among its distinctive features are a scrollable display, up to 50 decimal
+      precisions, unlimited variable storage, intelligent automatic completion
+      full keyboard-friendly and more than 15 built-in math function.
+    '';
+    maintainers = with maintainers; [
+      j0hax
+    ];
+    inherit (libsForQt5.qtbase.meta) platforms;
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e7a82f49c6f7..d3de0b25a3be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14525,8 +14525,6 @@ with pkgs;
     enableJupyter = false;
   };
 
-  speedcrunch = libsForQt5.callPackage ../applications/science/math/speedcrunch { };
-
   ### SCIENCE / MISC
 
   boinc-headless = boinc.override { headless = true; };
