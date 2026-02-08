From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] abcm2ps: 8.14.17 -> 8.14.18
Date: Sun, 08 Feb 2026 21:46:22 +0000
Message-ID: <488500.patch.12818a6900ff@nixpkgs.nixlore.dev>
In-Reply-To: <488500@nixpkgs.nixlore.dev>
References: <488500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488500/commits/12818a6900ffd48a25c905a5efaec7a3543cdd18
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abcm2ps/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/ab/abcm2ps/package.nix b/pkgs/by-name/ab/abcm2ps/package.nix
index 04e1bc40be09..c86060ee167a 100644
--- a/pkgs/by-name/ab/abcm2ps/package.nix
+++ b/pkgs/by-name/ab/abcm2ps/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchfossil,
-  fetchpatch2,
   docutils,
   pkg-config,
   freetype,
@@ -12,24 +11,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "abcm2ps";
-  version = "8.14.17";
+  version = "8.14.18";
 
   src = fetchfossil {
     url = "https://chiselapp.com/user/moinejf/repository/abcm2ps";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-YA36wfj7owKu/KyWgCj6U8EJEh831cFtQj4/JtH6kVg=";
+    hash = "sha256-2nmKjLEZ9dTk+oE16gBm9iheVlLvQFvcdc5FPcxaq6M=";
   };
 
-  patches = [
-    # fix build with C23
-    #   'bool' is a keyword with '-std=c23' onwards
-    #   error: 'bool' cannot be used here
-    (fetchpatch2 {
-      url = "https://salsa.debian.org/debian/abcm2ps/-/raw/f741931567bb8cac8c9ed8e73b7ba838e4c17eb3/debian/patches/c23.diff";
-      hash = "sha256-+2LuHqY5+nWykCYGEOazDeJAf9sggPNp2yiqMQRepfM=";
-    })
-  ];
-
   configureFlags = [
     "--INSTALL=install"
   ];
