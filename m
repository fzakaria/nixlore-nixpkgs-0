From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghidra: build sevenzipjbinding on aarch64-darwin
Date: Thu, 28 May 2026 18:46:35 +0000
Message-ID: <525313.patch.71a06f539ce4@nixpkgs.nixlore.dev>
In-Reply-To: <525313@nixpkgs.nixlore.dev>
References: <525313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525313/commits/71a06f539ce44f6e25860bc9cc54f09fa2d85650
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/build.nix | 57 ++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/pkgs/tools/security/ghidra/build.nix b/pkgs/tools/security/ghidra/build.nix
index d89c335cb8c2..cbb0a0be17d1 100644
--- a/pkgs/tools/security/ghidra/build.nix
+++ b/pkgs/tools/security/ghidra/build.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   lib,
   callPackage,
+  cmake,
   gradle,
   makeBinaryWrapper,
   openjdk21,
@@ -15,6 +16,7 @@
   ghidra-extensions,
   python3,
   python3Packages,
+  zulu8,
 }:
 
 let
@@ -45,6 +47,48 @@ let
     '';
   };
 
+  sevenzipjbinding = stdenv.mkDerivation (finalAttrs: {
+    pname = "sevenzipjbinding";
+    # Match Ghidra/Features/FileFormats/build.gradle
+    version = "16.02-2.01";
+
+    src = fetchFromGitHub {
+      owner = "borisbrodski";
+      repo = "sevenzipjbinding";
+      tag = "Release-${finalAttrs.version}";
+      hash = "sha256-MtdPBjXUNFc9KwMNMtxmQ1R+cW6dhum73d3KX76GjG0=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+      zulu8 # Upstream uses javah and Java 5 source compatibility
+    ];
+
+    postPatch = ''
+      # CMake 4 removed the LOCATION policy workaround
+      substituteInPlace CMakeLists.txt \
+        --replace-fail "cmake_policy(SET CMP0026 OLD)" "" \
+        --replace-fail "GET_TARGET_PROPERTY(SEVENZIP_JBINDING_LIB 7-Zip-JBinding LOCATION)" \
+          'SET(SEVENZIP_JBINDING_LIB "''${CMAKE_SHARED_LIBRARY_PREFIX}7-Zip-JBinding''${CMAKE_SHARED_LIBRARY_SUFFIX}")'
+    '';
+
+    cmakeFlags = [
+      "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+      "-DCMAKE_CXX_STANDARD=98"
+      "-DJAVA_SYSTEM=Mac"
+      "-DJAVA_ARCH=arm64"
+      "-DJAVA_JDK=${zulu8.home}"
+      "-DJAVA_INCLUDE_PATH2=${zulu8.home}/include/darwin"
+    ];
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm444 sevenzipjbinding-Mac-arm64.jar \
+        "$out/share/java/sevenzipjbinding-Mac-arm64.jar"
+      runHook postInstall
+    '';
+  });
+
   patches = [
     # Use our own protoc binary instead of the prebuilt one
     ./0001-Use-protobuf-gradle-plugin.patch
@@ -166,6 +210,19 @@ stdenv.mkDerivation (finalAttrs: {
     mv "${pkg_path}"/*/* "${pkg_path}"
     rmdir "''${f[@]}"
 
+    ${lib.optionalString isMacArm64 ''
+      # Ghidra also reads platform metadata from the JAR
+      fileFormats="${pkg_path}/Ghidra/Features/FileFormats"
+      rm -f "$fileFormats/lib"/sevenzipjbinding-all-platforms-*.jar
+      rm -rf "$fileFormats/data/sevenzipnativelibs"
+      cp ${sevenzipjbinding}/share/java/sevenzipjbinding-Mac-arm64.jar "$fileFormats/lib/"
+      substituteInPlace "$fileFormats/Module.manifest" \
+        --replace-fail "lib/sevenzipjbinding-all-platforms-16.02-2.01.jar LGPL 2.1" \
+          "lib/sevenzipjbinding-Mac-arm64.jar LGPL 2.1"
+      unzip -q ${sevenzipjbinding}/share/java/sevenzipjbinding-Mac-arm64.jar "Mac-arm64/*" \
+        -d "$fileFormats/data/sevenzipnativelibs"
+    ''}
+
     for f in Ghidra/Framework/Gui/src/main/resources/images/GhidraIcon*.png; do
       res=$(basename "$f" ".png" | cut -d"_" -f3 | cut -c11-)
       install -Dm444 "$f" "$out/share/icons/hicolor/''${res}x''${res}/apps/ghidra.png"
