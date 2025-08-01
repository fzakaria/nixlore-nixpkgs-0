From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.w32api: drop
Date: Fri, 01 Aug 2025 16:09:56 +0000
Message-ID: <430157.patch.bcee3e2e29bb@nixpkgs.nixlore.dev>
In-Reply-To: <430157@nixpkgs.nixlore.dev>
References: <430157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430157/commits/bcee3e2e29bb5a1d8c86cdcb49511dbc56f5f767
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is from mingw, not mingw-w64, and is not used at all
---
 pkgs/os-specific/windows/default.nix        |  2 --
 pkgs/os-specific/windows/w32api/default.nix | 26 ---------------------
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/os-specific/windows/w32api/default.nix

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 6cbf9a6399a5..b283ad114fb2 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -12,8 +12,6 @@ lib.makeScope newScope (
   self: with self; {
     dlfcn = callPackage ./dlfcn { };
 
-    w32api = callPackage ./w32api { };
-
     mingw_w64 = callPackage ./mingw-w64 {
       stdenv = stdenvNoLibc;
     };
diff --git a/pkgs/os-specific/windows/w32api/default.nix b/pkgs/os-specific/windows/w32api/default.nix
deleted file mode 100644
index be4b21bca0f4..000000000000
--- a/pkgs/os-specific/windows/w32api/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  stdenv,
-  fetchurl,
-  lib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "w32api";
-  version = "3.17-2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mingw/MinGW/Base/w32api/w32api-${lib.versions.majorMinor version}/w32api-${version}-mingw32-src.tar.lzma";
-    sha256 = "09rhnl6zikmdyb960im55jck0rdy5z9nlg3akx68ixn7khf3j8wb";
-  };
-
-  dontStrip = true;
-
-  meta = {
-    description = "Core win32 headers and libraries for MinGW";
-    downloadPage = "https://sourceforge.net/projects/mingw/files/MinGW/Base/w32api/";
-    license = lib.licenses.publicDomain;
-    maintainers = [ lib.maintainers.RossSmyth ];
-    platforms = lib.intersectLists lib.platforms.windows lib.platforms.x86;
-    teams = [ lib.teams.windows ];
-  };
-}
