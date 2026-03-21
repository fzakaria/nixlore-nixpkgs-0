From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ovito: 3.14.1 -> 3.15.0
Date: Sat, 21 Mar 2026 03:05:03 +0000
Message-ID: <501830.patch.46e6d90edc01@nixpkgs.nixlore.dev>
In-Reply-To: <501830@nixpkgs.nixlore.dev>
References: <501830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501830/commits/46e6d90edc01af66c211b4d66730c7914c8aa88c
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovito/package.nix | 10 +++++++---
 pkgs/by-name/ov/ovito/zstd.patch  | 13 -------------
 2 files changed, 7 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/ov/ovito/zstd.patch

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index ab4eaaa8e06b..15c3dd93554d 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -21,16 +21,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ovito";
-  version = "3.14.1";
+  version = "3.15.0";
 
   src = fetchFromGitLab {
     owner = "stuko";
     repo = "ovito";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SKE07bk/8cZ2etQtLrGZyp2DrNiyVk6mrgxlvJmG+Xk=";
+    hash = "sha256-017GjyHPHqrZt03lRFJn9yxFhD6HHyhX5vxsRX06PdA=";
     fetchSubmodules = true;
   };
-  patches = [ ./zstd.patch ];
+
+  postPatch = ''
+    substituteInPlace src/ovito/core/CMakeLists.txt \
+      --replace-fail " IF(OVITO_BUILD_CONDA)" " IF(TRUE)"
+  '';
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/ov/ovito/zstd.patch b/pkgs/by-name/ov/ovito/zstd.patch
deleted file mode 100644
index f5a9ce28ee09..000000000000
--- a/pkgs/by-name/ov/ovito/zstd.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/ovito/core/CMakeLists.txt b/src/ovito/core/CMakeLists.txt
-index 1b49746a6..7fda02bf4 100755
---- a/src/ovito/core/CMakeLists.txt
-+++ b/src/ovito/core/CMakeLists.txt
-@@ -188,7 +188,7 @@ IF(ZLIB_FOUND)
-         IF(OVITO_BUILD_CONDA)
-             TARGET_LINK_LIBRARIES(Core PUBLIC zstd::libzstd)
-         ELSE()
--            TARGET_LINK_LIBRARIES(Core PUBLIC zstd::libzstd_static)
-+            TARGET_LINK_LIBRARIES(Core PUBLIC zstd::libzstd)
-         ENDIF()
-         # Build the zstd zlib-wrapper source files.
-         TARGET_INCLUDE_DIRECTORIES(Core PUBLIC "$<BUILD_INTERFACE:${OVITO_SOURCE_BASE_DIR}/src/3rdparty/zstd/zlibWrapper>")
