From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/20] cataclysm: Move dda to its own directory
Date: Fri, 14 Nov 2025 20:45:21 +0000
Message-ID: <461699.patch.e3504653f769@nixpkgs.nixlore.dev>
In-Reply-To: <461699@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699/commits/e3504653f7695dcdfa139e611c8bee7787175e58
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/dda/git.nix          | 45 ++++++++++++++++++
 .../cataclysm-dda/dda/locale-path-git.patch   | 17 +++++++
 .../games/cataclysm-dda/dda/locale-path.patch | 17 +++++++
 pkgs/games/cataclysm-dda/dda/stable.nix       | 46 +++++++++++++++++++
 pkgs/games/cataclysm-dda/default.nix          |  4 +-
 pkgs/games/cataclysm-dda/git.nix              | 45 ------------------
 pkgs/games/cataclysm-dda/stable.nix           | 46 -------------------
 7 files changed, 127 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/games/cataclysm-dda/dda/git.nix
 create mode 100644 pkgs/games/cataclysm-dda/dda/locale-path-git.patch
 create mode 100644 pkgs/games/cataclysm-dda/dda/locale-path.patch
 create mode 100644 pkgs/games/cataclysm-dda/dda/stable.nix
 delete mode 100644 pkgs/games/cataclysm-dda/git.nix
 delete mode 100644 pkgs/games/cataclysm-dda/stable.nix

diff --git a/pkgs/games/cataclysm-dda/dda/git.nix b/pkgs/games/cataclysm-dda/dda/git.nix
new file mode 100644
index 000000000000..ddd0bbf936fe
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/dda/git.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  pkgs,
+  attachPkgs,
+  tiles ? true,
+  debug ? false,
+  useXdgDir ? false,
+  version ? "2024-12-11",
+  rev ? "b871679a2d54dbc6bf3e6566033fadd2dc651592",
+  sha256 ? "sha256-t9R0QPky7zvjgGMq4kV8DdQFToJ/qngbJCw+8FlQztM=",
+}:
+
+let
+  common = callPackage ./../common.nix {
+    inherit tiles debug useXdgDir;
+  };
+
+  self = common.overrideAttrs (common: rec {
+    pname = common.pname + "-git";
+    inherit version;
+
+    src = fetchFromGitHub {
+      owner = "CleverRaven";
+      repo = "Cataclysm-DDA";
+      inherit rev sha256;
+    };
+
+    patches = [
+      # Unconditionally look for translation files in $out/share/locale
+      ./locale-path-git.patch
+    ];
+
+    makeFlags = common.makeFlags ++ [
+      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
+    ];
+
+    meta = common.meta // {
+      maintainers = with lib.maintainers; common.meta.maintainers ++ [ rardiol ];
+    };
+  });
+in
+
+attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/dda/locale-path-git.patch b/pkgs/games/cataclysm-dda/dda/locale-path-git.patch
new file mode 100644
index 000000000000..480f7107946e
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/dda/locale-path-git.patch
@@ -0,0 +1,17 @@
+diff --git a/src/translations.cpp b/src/translations.cpp
+--- a/src/translations.cpp
++++ b/src/translations.cpp
+@@ -52,13 +52,11 @@ std::string locale_dir()
+ #define CATA_IS_ON_BSD
+ #endif
+ 
+-#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
+     if( !PATH_INFO::base_path().get_logical_root_path().empty() ) {
+         loc_dir = ( PATH_INFO::base_path() / "share" / "locale" ).generic_u8string();
+     } else {
+         loc_dir = PATH_INFO::langdir();
+     }
+-#endif
+ #endif // LOCALIZE
+     return loc_dir;
+ }
diff --git a/pkgs/games/cataclysm-dda/dda/locale-path.patch b/pkgs/games/cataclysm-dda/dda/locale-path.patch
new file mode 100644
index 000000000000..8f18b0ffb71e
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/dda/locale-path.patch
@@ -0,0 +1,17 @@
+diff --git a/src/translations.cpp b/src/translations.cpp
+--- a/src/translations.cpp
++++ b/src/translations.cpp
+@@ -52,13 +52,11 @@ std::string locale_dir()
+ #define CATA_IS_ON_BSD
+ #endif
+
+-#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
+     if( !PATH_INFO::base_path().empty() ) {
+         loc_dir = PATH_INFO::base_path() + "share/locale";
+     } else {
+         loc_dir = PATH_INFO::langdir();
+     }
+-#endif
+ #endif // LOCALIZE
+     return loc_dir;
+ }
diff --git a/pkgs/games/cataclysm-dda/dda/stable.nix b/pkgs/games/cataclysm-dda/dda/stable.nix
new file mode 100644
index 000000000000..2c6307665a31
--- /dev/null
+++ b/pkgs/games/cataclysm-dda/dda/stable.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  callPackage,
+  fetchFromGitHub,
+  fetchpatch,
+  pkgs,
+  wrapCDDA,
+  attachPkgs,
+  tiles ? true,
+  debug ? false,
+  useXdgDir ? false,
+}:
+
+let
+  common = callPackage ./../common.nix {
+    inherit tiles debug useXdgDir;
+  };
+
+  self = common.overrideAttrs (common: rec {
+    version = "0.H";
+
+    src = fetchFromGitHub {
+      owner = "CleverRaven";
+      repo = "Cataclysm-DDA";
+      tag = "${version}-RELEASE";
+      sha256 = "sha256-ZCD5qgqYSX7sS+Tc1oNYq9soYwNUUuWamY2uXfLjGoY=";
+    };
+
+    patches = [
+      # fix compilation of the vendored flatbuffers under gcc14
+      (fetchpatch {
+        name = "fix-flatbuffers-with-gcc14";
+        url = "https://github.com/CleverRaven/Cataclysm-DDA/commit/1400b1018ff37196bd24ba4365bd50beb571ac14.patch";
+        hash = "sha256-H0jct6lSQxu48eOZ4f8HICxo89qX49Ksw+Xwwtp7iFM=";
+      })
+      # Unconditionally look for translation files in $out/share/locale
+      ./locale-path.patch
+    ];
+
+    meta = common.meta // {
+      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
+    };
+  });
+in
+
+attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/default.nix b/pkgs/games/cataclysm-dda/default.nix
index 3502d7c0fb54..a02d46020b55 100644
--- a/pkgs/games/cataclysm-dda/default.nix
+++ b/pkgs/games/cataclysm-dda/default.nix
@@ -4,13 +4,13 @@ let
   callPackage = newScope self;
 
   stable = rec {
-    tiles = callPackage ./stable.nix { };
+    tiles = callPackage ./dda/stable.nix { };
 
     curses = tiles.override { tiles = false; };
   };
 
   git = rec {
-    tiles = callPackage ./git.nix { };
+    tiles = callPackage ./dda/git.nix { };
 
     curses = tiles.override { tiles = false; };
   };
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
deleted file mode 100644
index 0bab2db0ba3b..000000000000
--- a/pkgs/games/cataclysm-dda/git.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchFromGitHub,
-  pkgs,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
-  version ? "2024-12-11",
-  rev ? "b871679a2d54dbc6bf3e6566033fadd2dc651592",
-  sha256 ? "sha256-t9R0QPky7zvjgGMq4kV8DdQFToJ/qngbJCw+8FlQztM=",
-}:
-
-let
-  common = callPackage ./common.nix {
-    inherit tiles debug useXdgDir;
-  };
-
-  self = common.overrideAttrs (common: rec {
-    pname = common.pname + "-git";
-    inherit version;
-
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      inherit rev sha256;
-    };
-
-    patches = [
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path-git.patch
-    ];
-
-    makeFlags = common.makeFlags ++ [
-      "VERSION=git-${version}-${lib.substring 0 8 src.rev}"
-    ];
-
-    meta = common.meta // {
-      maintainers = with lib.maintainers; common.meta.maintainers ++ [ rardiol ];
-    };
-  });
-in
-
-attachPkgs pkgs self
diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
deleted file mode 100644
index cd3a9d556ecc..000000000000
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  callPackage,
-  fetchFromGitHub,
-  fetchpatch,
-  pkgs,
-  wrapCDDA,
-  attachPkgs,
-  tiles ? true,
-  debug ? false,
-  useXdgDir ? false,
-}:
-
-let
-  common = callPackage ./common.nix {
-    inherit tiles debug useXdgDir;
-  };
-
-  self = common.overrideAttrs (common: rec {
-    version = "0.H";
-
-    src = fetchFromGitHub {
-      owner = "CleverRaven";
-      repo = "Cataclysm-DDA";
-      tag = "${version}-RELEASE";
-      sha256 = "sha256-ZCD5qgqYSX7sS+Tc1oNYq9soYwNUUuWamY2uXfLjGoY=";
-    };
-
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
-
-    meta = common.meta // {
-      changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
-    };
-  });
-in
-
-attachPkgs pkgs self
