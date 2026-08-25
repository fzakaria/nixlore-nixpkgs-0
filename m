From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qmk: Add AVR test
Date: Tue, 25 Aug 2026 22:06:21 +0000
Message-ID: <556550.patch.973492e02158@nixpkgs.nixlore.dev>
In-Reply-To: <556550@nixpkgs.nixlore.dev>
References: <556550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556550/commits/973492e02158fc0b2b6ed0088b368695ee4b75be
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qmk/avr.nix     | 31 +++++++++++++++++++++++++++++++
 pkgs/by-name/qm/qmk/package.nix | 13 +++++++++++--
 2 files changed, 42 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/qm/qmk/avr.nix

diff --git a/pkgs/by-name/qm/qmk/avr.nix b/pkgs/by-name/qm/qmk/avr.nix
new file mode 100644
index 000000000000..3913b1f6ea34
--- /dev/null
+++ b/pkgs/by-name/qm/qmk/avr.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  qmk,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "qmk-avr";
+  version = "none";
+
+  src = fetchFromGitHub {
+    owner = "qmk";
+    repo = "qmk_firmware";
+    tag = "0.33.13";
+    fetchSubmodules = true;
+    hash = "sha256-FDN+pQrgdKqleku5L6xViajY1jEkjZZX5ZGx46N8dkw=";
+  };
+
+  nativeBuildInputs = [
+    qmk
+  ];
+
+  buildPhase = ''
+    qmk compile -kb bpiphany/pegasushoof -km default -e VERBOSE=true -e SKIP_GIT=true -e LTO_ENABLE=true
+  '';
+
+  installPhase = ''
+    mkdir "$out"
+    cp .build/*.hex "$out"
+  '';
+}
diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index e0dfefaf9126..7a6bc90fbf42 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -12,6 +12,8 @@
   binutils,
   gcc,
   libc,
+  # TESTING ONLY
+  pkgsCross,
 }:
 let
   runtimeBuildTools = [
@@ -67,9 +69,16 @@ python3Packages.buildPythonApplication (finalAttrs: {
   # no tests implemented
   doCheck = false;
 
-  # Passthru helper for getting the AVR-targetting QMK
-  passthru.avr = pkgsCross.buildPackages.qmk;
+  passthru = {
+    # Passthru helper for getting an AVR-targetting QMK
+    avr = pkgsCross.buildPackages.qmk;
 
+    tests = {
+      # Cannot use finalAttrs.finalPackage here
+      # because it is not spliced, and this must be spliced.
+      avr = pkgsCross.avr.callPackage ./avr.nix { };
+    };
+  };
   meta = {
     homepage = "https://github.com/qmk/qmk_cli";
     description = "Program to help users work with QMK Firmware";
