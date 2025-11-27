From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ocamlPackages.ptset: small cleaning
Date: Thu, 27 Nov 2025 10:04:07 +0000
Message-ID: <465554.patch.c07327640cbe@nixpkgs.nixlore.dev>
In-Reply-To: <465554@nixpkgs.nixlore.dev>
References: <465554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465554/commits/c07327640cbeef870b9a7d36c7be68777ae2159b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 256a78f4df194abd554cfca62317402032793112)
---
 pkgs/development/ocaml-modules/ptset/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ptset/default.nix b/pkgs/development/ocaml-modules/ptset/default.nix
index bdf39ad27e3e..9058730fade6 100644
--- a/pkgs/development/ocaml-modules/ptset/default.nix
+++ b/pkgs/development/ocaml-modules/ptset/default.nix
@@ -5,15 +5,13 @@
   stdlib-shims,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "ptset";
   version = "1.0.1";
 
-  useDune2 = true;
-
   src = fetchurl {
-    url = "https://github.com/backtracking/ptset/releases/download/${version}/ptset-${version}.tbz";
-    sha256 = "1pr80mgk12l93mdq1wfsv2b6ccraxs334d5h92qzjh7bw2g13424";
+    url = "https://github.com/backtracking/ptset/releases/download/${finalAttrs.version}/ptset-${finalAttrs.version}.tbz";
+    hash = "sha256-RJARnuDrQPmxSLA0MobuKjNmltja8YBbHYmKMF8FKN8=";
   };
 
   doCheck = true;
@@ -26,4 +24,4 @@ buildDunePackage rec {
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.vbgl ];
   };
-}
+})
