From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] moved fvp
Date: Tue, 25 Nov 2025 18:49:06 +0000
Message-ID: <465019.patch.a21327ee6c06@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/a21327ee6c0634d45e63fe4bf2b2c6e4f5304e76
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/fvp.nix               | 36 +++++++++++++++++++
 pkgs/by-name/fl/fladder/package.nix           |  2 +-
 .../dart/package-source-builders/default.nix  |  1 -
 .../package-source-builders/fvp/default.nix   | 36 -------------------
 4 files changed, 37 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/fl/fladder/fvp.nix
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/fvp/default.nix

diff --git a/pkgs/by-name/fl/fladder/fvp.nix b/pkgs/by-name/fl/fladder/fvp.nix
new file mode 100644
index 000000000000..42cbfef1ee85
--- /dev/null
+++ b/pkgs/by-name/fl/fladder/fvp.nix
@@ -0,0 +1,36 @@
+{
+  stdenv,
+  fetchurl,
+  fvpVersion,
+  fvpHash,
+}:
+
+{ version, src, ... }:
+
+let
+  # MDK SDK required by fvp plugin
+  mdk-sdk = fetchurl {
+    url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${fvpVersion}/mdk-sdk-linux-x64.tar.xz";
+    hash = fvpHash;
+  };
+in
+stdenv.mkDerivation {
+  pname = "fvp";
+  inherit version src;
+  inherit (src) passthru;
+
+  postPatch = ''
+    # Pre-provision the MDK SDK by extracting it directly to avoid downloading during build
+    mkdir -p linux
+    tar -xf ${mdk-sdk} -C linux
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    cp -r ./* $out/
+
+    runHook postInstall
+  '';
+}
diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index f9dc54f6ef69..ed4d12158f44 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -57,7 +57,7 @@ flutter335.buildFlutterApplication rec {
       miMallocHash = "sha256-Kxv/b3F/lyXHC/jXnkeG2hPeiicAWeS6C90mKue+Rus=";
     };
 
-    fvp = callPackage ../../../development/compilers/dart/package-source-builders/fvp/default.nix {
+    fvp = callPackage ./fvp.nix {
       fvpVersion = pubspecLock.packages.fvp.version;
       fvpHash = "sha256-GaHaNYGUANhosX1Aq7ehGeGGwCxu3Ar1NxgTSyPhnhA=";
     };
diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index ad85f9d3a985..2f9d42b27b75 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -2,7 +2,6 @@
 
 {
   file_picker = callPackage ./file_picker { };
-  fvp = callPackage ./fvp { };
   flutter_discord_rpc = callPackage ./flutter_discord_rpc { };
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
deleted file mode 100644
index 42cbfef1ee85..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  fvpVersion,
-  fvpHash,
-}:
-
-{ version, src, ... }:
-
-let
-  # MDK SDK required by fvp plugin
-  mdk-sdk = fetchurl {
-    url = "https://github.com/wang-bin/mdk-sdk/releases/download/v${fvpVersion}/mdk-sdk-linux-x64.tar.xz";
-    hash = fvpHash;
-  };
-in
-stdenv.mkDerivation {
-  pname = "fvp";
-  inherit version src;
-  inherit (src) passthru;
-
-  postPatch = ''
-    # Pre-provision the MDK SDK by extracting it directly to avoid downloading during build
-    mkdir -p linux
-    tar -xf ${mdk-sdk} -C linux
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp -r ./* $out/
-
-    runHook postInstall
-  '';
-}
