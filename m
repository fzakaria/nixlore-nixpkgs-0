From: "Tobiasz Laskowski" <tobil4sk@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.luv: clean up ocaml version handling
Date: Thu, 26 Mar 2026 01:18:10 +0000
Message-ID: <503553.patch.41b660719803@nixpkgs.nixlore.dev>
In-Reply-To: <503553@nixpkgs.nixlore.dev>
References: <503553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503553/commits/41b660719803ab4a584a82ef7e0e3bb0c5ff0157
X-GitHub-Login: tobil4sk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OCaml 4.08 and below has been removed from nix so we can assume we have
at least 4.09.
---
 pkgs/development/ocaml-modules/luv/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
index 465d8c4b75cb..bfa6774d0575 100644
--- a/pkgs/development/ocaml-modules/luv/default.nix
+++ b/pkgs/development/ocaml-modules/luv/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildDunePackage,
-  ocaml,
   fetchurl,
   ctypes,
   result,
@@ -19,8 +18,6 @@ let
       pname = "luv";
       inherit version;
 
-      minimalOCamlVersion = "4.03";
-
       src = fetchurl {
         url = "https://github.com/aantron/luv/releases/download/${version}/luv-${version}.tar.gz";
         inherit sha256;
@@ -40,8 +37,7 @@ let
         result
       ];
       checkInputs = [ alcotest ];
-      # Alcotest depends on fmt that needs 4.08 or newer
-      doCheck = lib.versionAtLeast ocaml.version "4.08";
+      doCheck = true;
 
       meta = {
         homepage = "https://github.com/aantron/luv";
