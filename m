From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] opam-publish: 2.7.0 -> 2.7.1
Date: Wed, 27 Aug 2025 08:49:49 +0000
Message-ID: <437452.patch.47a7b2110bbc@nixpkgs.nixlore.dev>
In-Reply-To: <437452@nixpkgs.nixlore.dev>
References: <437452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437452/commits/47a7b2110bbc3138dbfd4c94ea3ecde035bc436c
X-GitHub-Login: darkprof83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e832d8befd2bf56ebfb9850250a3e156c5d0c8ff)
---
 pkgs/by-name/op/opam-publish/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opam-publish/package.nix b/pkgs/by-name/op/opam-publish/package.nix
index c078dbfba640..fc68b05728ff 100644
--- a/pkgs/by-name/op/opam-publish/package.nix
+++ b/pkgs/by-name/op/opam-publish/package.nix
@@ -17,15 +17,15 @@ let
     ;
 in
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "opam-publish";
-  version = "2.7.0";
+  version = "2.7.1";
 
   src = fetchFromGitHub {
     owner = "ocaml-opam";
     repo = "opam-publish";
-    rev = version;
-    hash = "sha256-Li7Js8mrxOrRNNuu8z4X+VXbuECfk7Gsgpy4d6R3RwU=";
+    tag = finalAttrs.version;
+    hash = "sha256-yaFkR+MxkN6/skXx9euKVjTGXk9DraxDj+/2XQuHK4I=";
   };
 
   buildInputs = [
@@ -48,4 +48,4 @@ buildDunePackage rec {
     ];
     maintainers = with lib.maintainers; [ niols ];
   };
-}
+})
