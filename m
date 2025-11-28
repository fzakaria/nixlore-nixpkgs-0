From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.coin: 0.1.4 -> 0.1.5
Date: Fri, 28 Nov 2025 19:27:34 +0000
Message-ID: <466029.patch.e4d624657d8a@nixpkgs.nixlore.dev>
In-Reply-To: <466029@nixpkgs.nixlore.dev>
References: <466029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466029/commits/e4d624657d8a0f67e9c5de31a7897f3cde3e94d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/coin/default.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/coin/default.nix b/pkgs/development/ocaml-modules/coin/default.nix
index 50b309d26f0e..a952f45c5c10 100644
--- a/pkgs/development/ocaml-modules/coin/default.nix
+++ b/pkgs/development/ocaml-modules/coin/default.nix
@@ -1,30 +1,19 @@
 {
   buildDunePackage,
   fetchurl,
-  findlib,
   lib,
-  ocaml,
-  re,
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "coin";
-  version = "0.1.4";
-  minimalOCamlVersion = "4.03";
+  version = "0.1.5";
+  minimalOCamlVersion = "4.06";
 
   src = fetchurl {
     url = "https://github.com/mirage/coin/releases/download/v${finalAttrs.version}/coin-${finalAttrs.version}.tbz";
-    sha256 = "sha256:0069qqswd1ik5ay3d5q1v1pz0ql31kblfsnv0ax0z8jwvacp3ack";
+    hash = "sha256-z2WzQ7zUFmZJTUqygTHguud6+NAcp36WubHbILXGR9g=";
   };
 
-  postPatch = ''
-    substituteInPlace src/dune --replace 'ocaml} ' \
-      'ocaml} -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib '
-  '';
-
-  nativeBuildInputs = [ findlib ];
-  buildInputs = [ re ];
-
   doCheck = true;
 
   meta = {
