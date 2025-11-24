From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.path=5Fglob:_0.2_=E2=86=92_0.3?=
Date: Mon, 24 Nov 2025 03:51:27 +0000
Message-ID: <464452.patch.0b7191afe907@nixpkgs.nixlore.dev>
In-Reply-To: <464452@nixpkgs.nixlore.dev>
References: <464452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464452/commits/0b7191afe907b0d45db5fe762cbff026e357d645
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/path_glob/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/path_glob/default.nix b/pkgs/development/ocaml-modules/path_glob/default.nix
index e0f56e6a6377..3808fd6d6eeb 100644
--- a/pkgs/development/ocaml-modules/path_glob/default.nix
+++ b/pkgs/development/ocaml-modules/path_glob/default.nix
@@ -4,13 +4,12 @@
   fetchurl,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "path_glob";
-  version = "0.2";
-  useDune2 = true;
+  version = "0.3";
   src = fetchurl {
-    url = "https://gasche.gitlab.io/path_glob/releases/path_glob-${version}.tbz";
-    sha256 = "01ra20bzjiihbgma74axsp70gqmid6x7jmiizg48mdkni0aa42ay";
+    url = "https://gasche.gitlab.io/path_glob/releases/path_glob-${finalAttrs.version}.tgz";
+    hash = "sha256-My2uI7cA+gUNH9bk89LiS43R2yyOpPdsVOLlSFHJ0iY=";
   };
 
   meta = {
@@ -18,4 +17,4 @@ buildDunePackage rec {
     description = "Checking glob patterns on paths";
     license = lib.licenses.lgpl2Only;
   };
-}
+})
