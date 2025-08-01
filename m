From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.mingwrt: drop
Date: Fri, 01 Aug 2025 15:49:57 +0000
Message-ID: <430153.patch.f13cf0819c70@nixpkgs.nixlore.dev>
In-Reply-To: <430153@nixpkgs.nixlore.dev>
References: <430153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430153/commits/f13cf0819c7091e629f3226d3267d94737ded48a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken package, not used at all in nixpkgs
---
 pkgs/os-specific/windows/default.nix         |  3 ---
 pkgs/os-specific/windows/mingwrt/default.nix | 25 --------------------
 2 files changed, 28 deletions(-)
 delete mode 100644 pkgs/os-specific/windows/mingwrt/default.nix

diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
index 8647fa39d78a..61e5d2bd94ba 100644
--- a/pkgs/os-specific/windows/default.nix
+++ b/pkgs/os-specific/windows/default.nix
@@ -17,9 +17,6 @@ lib.makeScope newScope (
 
     w32api = callPackage ./w32api { };
 
-    mingwrt = callPackage ./mingwrt { };
-    mingw_runtime = mingwrt;
-
     mingw_w64 = callPackage ./mingw-w64 {
       stdenv = stdenvNoLibc;
     };
diff --git a/pkgs/os-specific/windows/mingwrt/default.nix b/pkgs/os-specific/windows/mingwrt/default.nix
deleted file mode 100644
index 7a116bcfeb80..000000000000
--- a/pkgs/os-specific/windows/mingwrt/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mingwrt";
-  version = "5.0.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/mingw/MinGW/Base/mingwrt/mingwrt-${version}/mingwrt-${version}-mingw32-src.tar.xz";
-    sha256 = "1vj6f578wcffdmy7zzf7xz1lw57kxjy08j0k1n28f0j4ylrk68vp";
-  };
-
-  meta = {
-    platforms = lib.platforms.windows;
-  };
-
-  dontStrip = true;
-  hardeningDisable = [
-    "stackprotector"
-    "fortify"
-  ];
-}
