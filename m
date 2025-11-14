From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] cataclysm.dark-days-ahead: Use fixed-point builder
Date: Fri, 14 Nov 2025 20:45:31 +0000
Message-ID: <461699.patch.7d56ea6b754c@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/7d56ea6b754c323df68859ab83c1f397b903fe66
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/dda/stable.nix | 67 ++++++++++++-------------
 pkgs/games/cataclysm-dda/default.nix    |  4 +-
 2 files changed, 35 insertions(+), 36 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/dda/stable.nix b/pkgs/games/cataclysm-dda/dda/stable.nix
index 2c6307665a31..d23a9b8d1e08 100644
--- a/pkgs/games/cataclysm-dda/dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/dda/stable.nix
@@ -1,46 +1,45 @@
 {
   lib,
-  callPackage,
   fetchFromGitHub,
   fetchpatch,
-  pkgs,
-  wrapCDDA,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
+  mkCataclysm,
 }:
 
-let
-  common = callPackage ./../common.nix {
-    inherit tiles debug useXdgDir;
+mkCataclysm (finalAttrs: {
+  version = "0.H";
+
+  src = fetchFromGitHub {
+    owner = "CleverRaven";
+    repo = "Cataclysm-DDA";
+    tag = "${finalAttrs.version}-RELEASE";
+    hash = "sha256-ZCD5qgqYSX7sS+Tc1oNYq9soYwNUUuWamY2uXfLjGoY=";
   };
 
-  self = common.overrideAttrs (common: rec {
-    version = "0.H";
+  patches = [
+    # fix compilation of the vendored flatbuffers under gcc14
+    (fetchpatch {
+      name = "fix-flatbuffers-with-gcc14";
+      url = "https://github.com/CleverRaven/Cataclysm-DDA/commit/1400b1018ff37196bd24ba4365bd50beb571ac14.patch";
+      hash = "sha256-H0jct6lSQxu48eOZ4f8HICxo89qX49Ksw+Xwwtp7iFM=";
+    })
+    # Unconditionally look for translation files in $out/share/locale
+    ./locale-path.patch
+  ];
 
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      tag = "${version}-RELEASE";
-      sha256 = "sha256-ZCD5qgqYSX7sS+Tc1oNYq9soYwNUUuWamY2uXfLjGoY=";
-    };
+  postPatch = ''
+    patchShebangs lang/compile_mo.sh
 
-    patches = [
-      # fix compilation of the vendored flatbuffers under gcc14
-      (fetchpatch {
-        name = "fix-flatbuffers-with-gcc14";
-        url = "https://github.com/CleverRaven/Cataclysm-DDA/commit/1400b1018ff37196bd24ba4365bd50beb571ac14.patch";
-        hash = "sha256-H0jct6lSQxu48eOZ4f8HICxo89qX49Ksw+Xwwtp7iFM=";
-      })
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path.patch
-    ];
+    # Werror causes builds to fail on newer compilers
+    substituteInPlace CMakeLists.txt Makefile \
+      --replace-fail "-Werror" ""
 
-    meta = common.meta // {
-      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
-    };
-  });
-in
+    # The CMake build doesn't work without the git binary,
+    # so just hardcode the version in regardless.
+    substituteInPlace src/version.cpp \
+      --replace-fail "return VERSION" 'return "${finalAttrs.version}"'
+  '';
 
-attachPkgs pkgs self
+  meta = {
+    changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${finalAttrs.version}/data/changelog.txt";
+  };
+})
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 3b00cd7c6916..1421827a2e85 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -10,9 +10,9 @@ lib.makeScope newScope (
   in
   {
     dark-days-ahead = {
-      tiles = callPackage ./dda/stable.nix { };
+      tiles = self.attachPkgs self.pkgs (self.darkDaysAhead.curses.overrideAttrs { hasTiles = false; });
 
-      curses = self.darkDaysAhead.tiles.override { tiles = false; };
+      curses = self.attachPkgs self.pkgs (callPackage ./dda/git.nix { });
     };
 
     dark-days-ahead-unstable = {
