From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] windows: Fix meta.platforms
Date: Fri, 01 Aug 2025 18:19:35 +0000
Message-ID: <430184.patch.0676bf314167@nixpkgs.nixlore.dev>
In-Reply-To: <430184@nixpkgs.nixlore.dev>
References: <430184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430184/commits/0676bf314167bb4a885cd6203701bc987ed356bd
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/libgnurx/default.nix    | 2 +-
 pkgs/os-specific/windows/mcfgthreads/default.nix | 2 +-
 pkgs/os-specific/windows/mingw-w64/headers.nix   | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/windows/libgnurx/default.nix b/pkgs/os-specific/windows/libgnurx/default.nix
index c67a52ef93be..d8ce444d2390 100644
--- a/pkgs/os-specific/windows/libgnurx/default.nix
+++ b/pkgs/os-specific/windows/libgnurx/default.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://sourceforge.net/projects/mingw/files/Other/UserContributed/regex/";
     description = "Regex functionality from glibc extracted into a separate library for win32";
     license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.windows;
+    platforms = lib.platforms.mingw;
     teams = [ lib.teams.windows ];
   };
 }
diff --git a/pkgs/os-specific/windows/mcfgthreads/default.nix b/pkgs/os-specific/windows/mcfgthreads/default.nix
index 11ec8db38797..287aff0178f2 100644
--- a/pkgs/os-specific/windows/mcfgthreads/default.nix
+++ b/pkgs/os-specific/windows/mcfgthreads/default.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/lhmouse/mcfgthread/wiki";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.windows;
+    platforms = lib.platforms.mingw;
   };
 }
diff --git a/pkgs/os-specific/windows/mingw-w64/headers.nix b/pkgs/os-specific/windows/mingw-w64/headers.nix
index abcf07bd374e..f038a5fc01e9 100644
--- a/pkgs/os-specific/windows/mingw-w64/headers.nix
+++ b/pkgs/os-specific/windows/mingw-w64/headers.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     downloadPage = "https://sourceforge.net/projects/mingw/files/Other/UserContributed/regex/";
     description = "Collection of headers and libraries for building native Windows applications";
     license = lib.licenses.publicDomain;
-    platforms = lib.platforms.windows;
+    platforms = lib.platforms.mingw;
     teams = [ lib.teams.windows ];
   };
 })
