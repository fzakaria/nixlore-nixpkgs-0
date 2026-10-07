From: "Minhyeok Lee" <135730548+constkarma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] d2coding: avoid recursive attribute set
Date: Wed, 07 Oct 2026 05:07:33 +0000
Message-ID: <571178.patch.a00aed9f8b86@nixpkgs.nixlore.dev>
In-Reply-To: <571178@nixpkgs.nixlore.dev>
References: <571178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571178/commits/a00aed9f8b86a57da86a952659ed653502017bdf
X-GitHub-Login: constkarma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the version outside of mkDerivation and name the release date used
in the source archive URL.
---
 pkgs/by-name/d2/d2coding/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/d2/d2coding/package.nix b/pkgs/by-name/d2/d2coding/package.nix
index 21228a8db84c..9acfb035ddc5 100644
--- a/pkgs/by-name/d2/d2coding/package.nix
+++ b/pkgs/by-name/d2/d2coding/package.nix
@@ -4,12 +4,16 @@
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
-  pname = "d2codingfont";
+let
   version = "1.3.2";
+  releaseDate = "20180524";
+in
+stdenvNoCC.mkDerivation {
+  pname = "d2codingfont";
+  inherit version;
 
   src = fetchzip {
-    url = "https://github.com/naver/d2codingfont/releases/download/VER${version}/D2Coding-Ver${version}-20180524.zip";
+    url = "https://github.com/naver/d2codingfont/releases/download/VER${version}/D2Coding-Ver${version}-${releaseDate}.zip";
     stripRoot = false;
     hash = "sha256-iC6iaUSVg4zt3wVFJUU4HEeswuKDOTFsAxq/0gRiOCA=";
   };
