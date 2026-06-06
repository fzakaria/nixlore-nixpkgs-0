From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cataclysm-dda: 0.H-2025-07-10-0402 -> 0.I
Date: Sat, 06 Jun 2026 19:33:39 +0000
Message-ID: <528919.patch.d56af359752d@nixpkgs.nixlore.dev>
In-Reply-To: <528919@nixpkgs.nixlore.dev>
References: <528919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528919/commits/d56af359752d82c2949003a595c981d575b4e59f
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cataclysm-dda/locale-path.patch | 17 -----------------
 pkgs/games/cataclysm-dda/stable.nix        | 12 +++---------
 2 files changed, 3 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/games/cataclysm-dda/locale-path.patch

diff --git a/pkgs/games/cataclysm-dda/locale-path.patch b/pkgs/games/cataclysm-dda/locale-path.patch
deleted file mode 100644
index 8f18b0ffb71e..000000000000
--- a/pkgs/games/cataclysm-dda/locale-path.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/src/translations.cpp b/src/translations.cpp
---- a/src/translations.cpp
-+++ b/src/translations.cpp
-@@ -52,13 +52,11 @@ std::string locale_dir()
- #define CATA_IS_ON_BSD
- #endif
-
--#if !defined(__ANDROID__) && ((defined(__linux__) || defined(CATA_IS_ON_BSD) || (defined(MACOSX) && !defined(TILES))))
-     if( !PATH_INFO::base_path().empty() ) {
-         loc_dir = PATH_INFO::base_path() + "share/locale";
-     } else {
-         loc_dir = PATH_INFO::langdir();
-     }
--#endif
- #endif // LOCALIZE
-     return loc_dir;
- }
diff --git a/pkgs/games/cataclysm-dda/stable.nix b/pkgs/games/cataclysm-dda/stable.nix
index 8d73e2d162c6..0bd4de5301cc 100644
--- a/pkgs/games/cataclysm-dda/stable.nix
+++ b/pkgs/games/cataclysm-dda/stable.nix
@@ -17,21 +17,15 @@ let
   };
 
   self = common.overrideAttrs (common: rec {
-    version = "0.H-2025-07-10-0402";
+    version = "0.I";
 
     src = fetchFromGitHub {
       owner = "CleverRaven";
       repo = "Cataclysm-DDA";
-      # Head of 0.H-branch
-      tag = "cdda-${version}";
-      sha256 = "sha256-r4cl8cij68WmQRfg+DHQIeDBIwhgwSre6kAUYZaCPR8=n";
+      tag = "${version}";
+      hash = "sha256-nzHqN6WjhuR1IoJ50XryI3B1fUQPepzGMaDJzudUaVI=";
     };
 
-    patches = [
-      # Unconditionally look for translation files in $out/share/locale
-      ./locale-path.patch
-    ];
-
     meta = common.meta // {
       changelog = "https://github.com/CleverRaven/Cataclysm-DDA/blob/${version}/data/changelog.txt";
     };
