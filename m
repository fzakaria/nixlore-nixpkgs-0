From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_babelstone-han:_13.0.3_=E2=86=92_16.0.3?=
Date: Tue, 15 Jul 2025 05:24:13 +0000
Message-ID: <425296.patch.0c63fcbdb149@nixpkgs.nixlore.dev>
In-Reply-To: <425296@nixpkgs.nixlore.dev>
References: <425296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425296/commits/0c63fcbdb1497138d394494b617a4ebf958ca96a
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babelstone-han/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ba/babelstone-han/package.nix b/pkgs/by-name/ba/babelstone-han/package.nix
index d5f674109016..658fd90c89f1 100644
--- a/pkgs/by-name/ba/babelstone-han/package.nix
+++ b/pkgs/by-name/ba/babelstone-han/package.nix
@@ -4,14 +4,17 @@
   fetchzip,
 }:
 
+let
+  version = "16.0.3";
+in
+
 stdenvNoCC.mkDerivation {
   pname = "babelstone-han";
-  version = "13.0.3";
+  inherit version;
 
   src = fetchzip {
-    # upstream download links are unversioned, so hash changes
-    url = "https://web.archive.org/web/20200210125314/https://www.babelstone.co.uk/Fonts/Download/BabelStoneHan.zip";
-    hash = "sha256-LLhNtHu2hh5DY2XVSrLuVzzR6OtMdSSHetyA0k1IFs0=";
+    url = "https://babelstone.co.uk/Fonts/Download/BabelStoneHan-${version}.zip";
+    hash = "sha256-HmmRJLs51hoHoKQYdjbiivnJl+RhcBwzkng+5PoqX10=";
   };
 
   installPhase = ''
