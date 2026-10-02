From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] flatbuffers_23: migrate to generic
Date: Fri, 02 Oct 2026 15:47:54 +0000
Message-ID: <569486.patch.2ef4eefdf968@nixpkgs.nixlore.dev>
In-Reply-To: <569486@nixpkgs.nixlore.dev>
References: <569486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569486/commits/2ef4eefdf9686f4f7e901ec1519fa5a454ed83fa
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatbuffers/23.nix         |  4 ++
 pkgs/by-name/fl/flatbuffers_23/package.nix | 47 ----------------------
 pkgs/top-level/all-packages.nix            |  2 +
 3 files changed, 6 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/fl/flatbuffers/23.nix
 delete mode 100644 pkgs/by-name/fl/flatbuffers_23/package.nix

diff --git a/pkgs/by-name/fl/flatbuffers/23.nix b/pkgs/by-name/fl/flatbuffers/23.nix
new file mode 100644
index 000000000000..3dde658a6f76
--- /dev/null
+++ b/pkgs/by-name/fl/flatbuffers/23.nix
@@ -0,0 +1,4 @@
+import ./generic.nix {
+  version = "23.5.26";
+  hash = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";
+}
diff --git a/pkgs/by-name/fl/flatbuffers_23/package.nix b/pkgs/by-name/fl/flatbuffers_23/package.nix
deleted file mode 100644
index 3befe98ae47e..000000000000
--- a/pkgs/by-name/fl/flatbuffers_23/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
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
-  version = "23.5.26";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "flatbuffers";
-    rev = "v${version}";
-    hash = "sha256-e+dNPNbCHYDXUS/W+hMqf/37fhVgEGzId6rhP3cToTE=";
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
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 58ebdc769f81..0d06207b4eed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1361,6 +1361,8 @@ with pkgs;
 
   foxdot = with python3Packages; toPythonApplication foxdot;
 
+  flatbuffers_23 = callPackage ../by-name/fl/flatbuffers/23.nix { };
+
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
   gams = callPackage ../tools/misc/gams (config.gams or { });
