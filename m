From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.opam-file-format:_2.1.6_=E2=86=92_2.2?= =?utf-8?q?.0?=
Date: Fri, 05 Dec 2025 05:59:05 +0000
Message-ID: <468017.patch.a39ccc3124c3@nixpkgs.nixlore.dev>
In-Reply-To: <468017@nixpkgs.nixlore.dev>
References: <468017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468017/commits/a39ccc3124c3c6e984fa9be1f1169e02a295c830
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b2eaf26e71c593f1262ce31ef13602eced0b2eff)
---
 .../opam-file-format/default.nix              | 27 +++++++++----------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/ocaml-modules/opam-file-format/default.nix b/pkgs/development/ocaml-modules/opam-file-format/default.nix
index eaf87e5684f8..ceffbbfb914f 100644
--- a/pkgs/development/ocaml-modules/opam-file-format/default.nix
+++ b/pkgs/development/ocaml-modules/opam-file-format/default.nix
@@ -1,27 +1,26 @@
 {
   lib,
-  fetchFromGitHub,
+  fetchurl,
   buildDunePackage,
+  menhir,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "opam-file-format";
-  version = "2.1.6";
+  version = "2.2.0";
 
-  src = fetchFromGitHub {
-    owner = "ocaml";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-Ka9pMYB99kM+5X7wf9F13gUrjouZucGevvkSY0TaXGg=";
+  src = fetchurl {
+    url = "https://github.com/ocaml/opam-file-format/releases/download/${finalAttrs.version}/opam-file-format-${finalAttrs.version}.tar.gz";
+    hash = "sha256-SrU1Cw3L1EwFmrDFnYE2jzSvdwccDmXYHGpbm/ql6Ck=";
   };
 
-  useDune2 = true;
+  nativeBuildInputs = [ menhir ];
 
-  meta = with lib; {
+  meta = {
     description = "Parser and printer for the opam file syntax";
-    license = licenses.lgpl21;
-    maintainers = with maintainers; [ vbgl ];
+    license = lib.licenses.lgpl21;
+    maintainers = with lib.maintainers; [ vbgl ];
     homepage = "https://github.com/ocaml/opam-file-format/";
-    changelog = "https://github.com/ocaml/opam-file-format/raw/${version}/CHANGES";
+    changelog = "https://github.com/ocaml/opam-file-format/raw/${finalAttrs.version}/CHANGES";
   };
-}
+})
