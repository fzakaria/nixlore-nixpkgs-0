From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flatbuffers: make generic
Date: Fri, 02 Oct 2026 15:47:53 +0000
Message-ID: <569486.patch.7ab809890207@nixpkgs.nixlore.dev>
In-Reply-To: <569486@nixpkgs.nixlore.dev>
References: <569486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569486/commits/7ab809890207eba13b686af366c9a3d82d3ad3d7
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatbuffers/generic.nix | 51 +++++++++++++++++++++++++
 pkgs/by-name/fl/flatbuffers/package.nix | 47 +----------------------
 2 files changed, 53 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/fl/flatbuffers/generic.nix

diff --git a/pkgs/by-name/fl/flatbuffers/generic.nix b/pkgs/by-name/fl/flatbuffers/generic.nix
new file mode 100644
index 000000000000..f5ab5189a3aa
--- /dev/null
+++ b/pkgs/by-name/fl/flatbuffers/generic.nix
@@ -0,0 +1,51 @@
+{
+  version,
+  hash,
+}:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  python3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "flatbuffers";
+
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "flatbuffers";
+    tag = "v${finalAttrs.version}";
+    inherit hash;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    python3
+  ];
+
+  cmakeFlags = [
+    "-DFLATBUFFERS_BUILD_TESTS=${if finalAttrs.doCheck then "ON" else "OFF"}"
+    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
+  ];
+
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  checkTarget = "test";
+
+  meta = {
+    description = "Memory Efficient Serialization Library";
+    longDescription = ''
+      FlatBuffers is an efficient cross platform serialization library for
+      games and other memory constrained apps. It allows you to directly
+      access serialized data without unpacking/parsing it first, while still
+      having great forwards/backwards compatibility.
+    '';
+    homepage = "https://google.github.io/flatbuffers/";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.teh ];
+    mainProgram = "flatc";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
index 4ab64ae642ab..9682a4ce4139 100644
--- a/pkgs/by-name/fl/flatbuffers/package.nix
+++ b/pkgs/by-name/fl/flatbuffers/package.nix
@@ -1,47 +1,4 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  python3,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "flatbuffers";
+import ./generic.nix {
   version = "25.12.19";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    tag = "v${version}";
-    hash = "sha256-I4PthsQOOV8tsi5uRYudyqBPcbE+ZH8Q9j0Ms4HP9Ec=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    python3
-  ];
-
-  cmakeFlags = [
-    "-DFLATBUFFERS_BUILD_TESTS=${if doCheck then "ON" else "OFF"}"
-    "-DFLATBUFFERS_OSX_BUILD_UNIVERSAL=OFF"
-  ];
-
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
-  checkTarget = "test";
-
-  meta = {
-    description = "Memory Efficient Serialization Library";
-    longDescription = ''
-      FlatBuffers is an efficient cross platform serialization library for
-      games and other memory constrained apps. It allows you to directly
-      access serialized data without unpacking/parsing it first, while still
-      having great forwards/backwards compatibility.
-    '';
-    homepage = "https://google.github.io/flatbuffers/";
-    license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.teh ];
-    mainProgram = "flatc";
-    platforms = lib.platforms.unix;
-  };
+  hash = "sha256-I4PthsQOOV8tsi5uRYudyqBPcbE+ZH8Q9j0Ms4HP9Ec=";
 }
