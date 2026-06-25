From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yquake2{,-ctf,-ground-zero,-the-reckoning,-all-games}: convert to SRI hash
Date: Thu, 25 Jun 2026 22:45:07 +0000
Message-ID: <535417.patch.ffadc608f612@nixpkgs.nixlore.dev>
In-Reply-To: <535417@nixpkgs.nixlore.dev>
References: <535417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535417/commits/ffadc608f61259f54c8abe948074787dc2b56c69
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/by-name/yq/yquake2-all-games/package.nix     | 12 ++++++------
 pkgs/by-name/yq/yquake2-ctf/package.nix           |  6 +++---
 pkgs/by-name/yq/yquake2-ground-zero/package.nix   |  6 +++---
 pkgs/by-name/yq/yquake2-the-reckoning/package.nix |  6 +++---
 pkgs/by-name/yq/yquake2/package.nix               |  2 +-
 5 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/yq/yquake2-all-games/package.nix b/pkgs/by-name/yq/yquake2-all-games/package.nix
index 1af4624e773c..b998fa6d4078 100644
--- a/pkgs/by-name/yq/yquake2-all-games/package.nix
+++ b/pkgs/by-name/yq/yquake2-all-games/package.nix
@@ -16,21 +16,21 @@ let
       title = "ctf";
       version = "1.07";
       description = "'Capture The Flag' for Yamagi Quake II";
-      sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
+      hash = "sha256-NtItZ5iG42Tdk+Njrt/Pv7kj4KpK/qUzVdAbvCXkK0U=";
     }
     {
       id = "rogue";
       title = "ground-zero";
       version = "2.07";
       description = "'Ground Zero' for Yamagi Quake II";
-      sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
+      hash = "sha256-YTHnJbOTSvy5ZDF2WSFsdQwSHI9UDDcpiPr25t4mWdQ=";
     }
     {
       id = "xatrix";
       title = "the-reckoning";
       version = "2.08";
       description = "'The Reckoning' for Yamagi Quake II";
-      sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
+      hash = "sha256-WddiIUS6fJYCece3TUe0vjcCQyZpEAhTFp5ahMNz6fI=";
     }
   ];
 
@@ -42,15 +42,15 @@ let
         version
         description
         title
-        sha256
+        hash
         ;
       pname = "yquake2-${title}";
 
       src = fetchFromGitHub {
-        inherit sha256;
+        inherit hash;
         owner = "yquake2";
         repo = id;
-        rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+        tag = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
       };
 
       env =
diff --git a/pkgs/by-name/yq/yquake2-ctf/package.nix b/pkgs/by-name/yq/yquake2-ctf/package.nix
index 363a40559305..b86c1fb5abb9 100644
--- a/pkgs/by-name/yq/yquake2-ctf/package.nix
+++ b/pkgs/by-name/yq/yquake2-ctf/package.nix
@@ -15,7 +15,7 @@ let
     title = "ctf";
     version = "1.07";
     description = "'Capture The Flag' for Yamagi Quake II";
-    sha256 = "0i9bwhjvq6yhalrsbzjambh27fdzrzgswqz3jgfn9qw6k1kjvlin";
+    hash = "sha256-NtItZ5iG42Tdk+Njrt/Pv7kj4KpK/qUzVdAbvCXkK0U=";
   };
 
   gameDrv = stdenv.mkDerivation rec {
@@ -28,10 +28,10 @@ let
     pname = "yquake2-${title}";
 
     src = fetchFromGitHub {
-      inherit (game) sha256;
+      inherit (game) hash;
       owner = "yquake2";
       repo = id;
-      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+      tag = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
     };
 
     env =
diff --git a/pkgs/by-name/yq/yquake2-ground-zero/package.nix b/pkgs/by-name/yq/yquake2-ground-zero/package.nix
index 60a24836b540..dd52fd64dacc 100644
--- a/pkgs/by-name/yq/yquake2-ground-zero/package.nix
+++ b/pkgs/by-name/yq/yquake2-ground-zero/package.nix
@@ -15,7 +15,7 @@ let
     title = "ground-zero";
     version = "2.07";
     description = "'Ground Zero' for Yamagi Quake II";
-    sha256 = "1m2r4vgfdxpsi0lkf32liwf1433mdhhmjxiicjwzqjlkncjyfcb1";
+    hash = "sha256-YTHnJbOTSvy5ZDF2WSFsdQwSHI9UDDcpiPr25t4mWdQ=";
   };
 
   gameDrv = stdenv.mkDerivation rec {
@@ -28,10 +28,10 @@ let
     pname = "yquake2-${title}";
 
     src = fetchFromGitHub {
-      inherit (game) sha256;
+      inherit (game) hash;
       owner = "yquake2";
       repo = id;
-      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+      tag = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
     };
 
     env =
diff --git a/pkgs/by-name/yq/yquake2-the-reckoning/package.nix b/pkgs/by-name/yq/yquake2-the-reckoning/package.nix
index 14f849be4851..3b882f26e785 100644
--- a/pkgs/by-name/yq/yquake2-the-reckoning/package.nix
+++ b/pkgs/by-name/yq/yquake2-the-reckoning/package.nix
@@ -15,7 +15,7 @@ let
     title = "the-reckoning";
     version = "2.08";
     description = "'The Reckoning' for Yamagi Quake II";
-    sha256 = "1wp9fg1q8nly2r9hh4394r1h4dxyni3lvdy7g419cz5s8hhn5msr";
+    hash = "sha256-WddiIUS6fJYCece3TUe0vjcCQyZpEAhTFp5ahMNz6fI=";
   };
 
   gameDrv = stdenv.mkDerivation rec {
@@ -28,10 +28,10 @@ let
     pname = "yquake2-${title}";
 
     src = fetchFromGitHub {
-      inherit (game) sha256;
+      inherit (game) hash;
       owner = "yquake2";
       repo = id;
-      rev = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
+      tag = "${lib.toUpper id}_${builtins.replaceStrings [ "." ] [ "_" ] version}";
     };
 
     env =
diff --git a/pkgs/by-name/yq/yquake2/package.nix b/pkgs/by-name/yq/yquake2/package.nix
index 8600d5e9ee98..d38e0132401d 100644
--- a/pkgs/by-name/yq/yquake2/package.nix
+++ b/pkgs/by-name/yq/yquake2/package.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "yquake2";
     repo = "yquake2";
-    rev = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    tag = "QUAKE2_${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
     hash = "sha256-XD0Fnx3TZwZUvjLOpzM5oWoIQFykDuBOddQXudkiyB0=";
   };
 
