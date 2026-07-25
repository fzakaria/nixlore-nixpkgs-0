From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] organicmaps: 2026.05.27-11 -> 2026.07.23-6
Date: Sat, 25 Jul 2026 20:18:38 +0000
Message-ID: <545737.patch.1762d66add74@nixpkgs.nixlore.dev>
In-Reply-To: <545737@nixpkgs.nixlore.dev>
References: <545737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545737/commits/1762d66add7478d94da283915dbe9b848e7c1884
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../organicmaps/force-vendored-protobuf.patch | 24 -------------------
 pkgs/by-name/or/organicmaps/package.nix       | 21 +++++++++-------
 2 files changed, 13 insertions(+), 32 deletions(-)
 delete mode 100644 pkgs/by-name/or/organicmaps/force-vendored-protobuf.patch

diff --git a/pkgs/by-name/or/organicmaps/force-vendored-protobuf.patch b/pkgs/by-name/or/organicmaps/force-vendored-protobuf.patch
deleted file mode 100644
index 61f7c6cb7b9e..000000000000
--- a/pkgs/by-name/or/organicmaps/force-vendored-protobuf.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/3party/CMakeLists.txt b/3party/CMakeLists.txt
-index c802251db8..314f4d4543 100644
---- a/3party/CMakeLists.txt
-+++ b/3party/CMakeLists.txt
-@@ -33,9 +33,6 @@ if (NOT WITH_SYSTEM_PROVIDED_3PARTY)
-   # Add pugixml library.
-   add_subdirectory(pugixml)
- 
--  # Add protobuf library.
--  add_subdirectory(protobuf)
--
-   add_subdirectory(freetype)
-   add_subdirectory(icu)
-   add_subdirectory(harfbuzz)
-@@ -45,6 +42,9 @@ if (NOT WITH_SYSTEM_PROVIDED_3PARTY)
-   target_include_directories(utf8cpp SYSTEM INTERFACE "${OMIM_ROOT}/3party/utfcpp/source")
- endif()
- 
-+# Add protobuf library.
-+add_subdirectory(protobuf)
-+
- add_subdirectory(agg)
- add_subdirectory(bsdiff-courgette)
- add_subdirectory(glaze)
diff --git a/pkgs/by-name/or/organicmaps/package.nix b/pkgs/by-name/or/organicmaps/package.nix
index a94a7935227b..85e65e449b2e 100644
--- a/pkgs/by-name/or/organicmaps/package.nix
+++ b/pkgs/by-name/or/organicmaps/package.nix
@@ -29,22 +29,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "organicmaps";
-  version = "2026.05.27-11";
+  version = "2026.07.23-6";
 
   src = fetchFromGitHub {
     owner = "organicmaps";
     repo = "organicmaps";
     tag = "${finalAttrs.version}-android";
-    hash = "sha256-zLNQk9CCCk3linmAyAT5qsS5GhrOrlSVOdDf5koBwrc=";
+    hash = "sha256-eAuR7xtB3d2ZMiD6lxwVjx6rHl8YiXcrMY9Yze5Maiw=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Needs the very old protobuf 3.3, so we use the vendored one
-    # https://github.com/organicmaps/organicmaps/pull/6310
-    ./force-vendored-protobuf.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -85,6 +79,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = "-I${lib.getDev utf8cpp}/include/utf8cpp";
 
+  # The build system tries to install the vendored libblake3,
+  # but it fails because it can't find the .pc file.
+  # We create a dummy one and clean up everything afterwards.
+  preInstall = ''
+    touch libblake3.pc
+  '';
+  postInstall = ''
+    # Only contains static libblake3 stuff
+    rm -r $out/lib
+  '';
+
   passthru = {
     updateScript = nix-update-script {
       extraArgs = [
