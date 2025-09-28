From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] parallel: switch to `finalAttrs`
Date: Sun, 28 Sep 2025 09:53:51 +0000
Message-ID: <446868.patch.f775b4aea621@nixpkgs.nixlore.dev>
In-Reply-To: <446868@nixpkgs.nixlore.dev>
References: <446868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446868/commits/f775b4aea621c948bb6dae8b552523d8d83a9705
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parallel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/parallel/package.nix b/pkgs/by-name/pa/parallel/package.nix
index cc9dacc51e94..3ec39ba0bf25 100644
--- a/pkgs/by-name/pa/parallel/package.nix
+++ b/pkgs/by-name/pa/parallel/package.nix
@@ -10,12 +10,12 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "parallel";
   version = "20250822";
 
   src = fetchurl {
-    url = "mirror://gnu/parallel/parallel-${version}.tar.bz2";
+    url = "mirror://gnu/parallel/parallel-${finalAttrs.version}.tar.bz2";
     hash = "sha256-AZ0yhyKGfP/pGMRJNkMIwN8EhFbGkpm5FFGj5vrJFno=";
   };
 
@@ -86,4 +86,4 @@ stdenv.mkDerivation rec {
     ];
     mainProgram = "parallel";
   };
-}
+})
