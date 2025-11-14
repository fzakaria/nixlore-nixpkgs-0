From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] cataclysm.dark-days-ahead-unstable: Use fixed-point builder
Date: Fri, 14 Nov 2025 20:45:30 +0000
Message-ID: <461699.patch.65d368374a62@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/65d368374a620ab961182ec57eb24c9be713d4a4
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/dda/git.nix | 64 +++++++++++++---------------
 pkgs/games/cataclysm-dda/default.nix |  6 ++-
 2 files changed, 34 insertions(+), 36 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/dda/git.nix b/pkgs/games/cataclysm-dda/dda/git.nix
index ddd0bbf936fe..3f2dfdc635d9 100644
--- a/pkgs/games/cataclysm-dda/dda/git.nix
+++ b/pkgs/games/cataclysm-dda/dda/git.nix
@@ -1,45 +1,41 @@
 {
   lib,
-  callPackage,
   fetchFromGitHub,
-  pkgs,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
-  version ? "2024-12-11",
-  rev ? "b871679a2d54dbc6bf3e6566033fadd2dc651592",
-  sha256 ? "sha256-t9R0QPky7zvjgGMq4kV8DdQFToJ/qngbJCw+8FlQztM=",
+  mkCataclysm,
 }:
 
-let
-  common = callPackage ./../common.nix {
-    inherit tiles debug useXdgDir;
-  };
+mkCataclysm (finalAttrs: {
+  pname = "cataclysm-dda-git";
+  version = "2025-11-07-1337";
 
-  self = common.overrideAttrs (common: rec {
-    pname = common.pname + "-git";
-    inherit version;
+  src = fetchFromGitHub {
+    owner = "CleverRaven";
+    repo = "Cataclysm-DDA";
+    tag = "cdda-experimental-${finalAttrs.version}";
+    hash = "sha256-EnVN2OwWn8eWGaB/nYWxclKfU2H56plgQH32YNE6Xm4=";
+  };
 
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      inherit rev sha256;
-    };
+  patches = [
+    ./locale-path-git.patch
+  ];
+  postPatch = ''
+    patchShebangs lang/compile_mo.sh
 
-    patches = [
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path-git.patch
-    ];
+    # Werror causes builds to fail on newer compilers
+    substituteInPlace CMakeLists.txt Makefile \
+      --replace-fail "-Werror" ""
 
-    makeFlags = common.makeFlags ++ [
-      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
-    ];
+    # The CMake build doesn't work without the git binary,
+    # so just hardcode the version in regardless.
+    substituteInPlace src/version.cpp \
+      --replace-fail "return VERSION" 'return "${finalAttrs.version}"'
+  '';
 
-    meta = common.meta // {
-      maintainers = with lib.maintainers; common.meta.maintainers ++ [ rardiol ];
-    };
-  });
-in
+  makeFlags = [
+    "VERSION=${finalAttrs.version}"
+  ];
 
-attachPkgs pkgs self
+  meta = {
+    maintainers = with lib.maintainers; [ rardiol ];
+  };
+})
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 99d73273f1b9..3b00cd7c6916 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -16,9 +16,11 @@ lib.makeScope newScope (
     };
 
     dark-days-ahead-unstable = {
-      tiles = callPackage ./dda/git.nix { };
+      tiles = self.attachPkgs self.pkgs (
+        self.darkDaysAheadUnstable.curses.overrideAttrs { hasTiles = false; }
+      );
 
-      curses = self.darkDaysAheadUnstable.tiles.override { tiles = false; };
+      curses = self.attachPkgs self.pkgs (callPackage ./dda/git.nix { });
     };
 
     mkCataclysm = callPackage ./mkCataclysm.nix { };
