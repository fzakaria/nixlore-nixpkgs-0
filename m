From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] ocamlPackages.kcas: disable checks for OCaml 5.0
Date: Wed, 31 Dec 2025 09:58:19 +0000
Message-ID: <475538.patch.17700352078f@nixpkgs.nixlore.dev>
In-Reply-To: <475538@nixpkgs.nixlore.dev>
References: <475538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475538/commits/17700352078f4ab360639f3244676fb2fa1e2770
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/kcas/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/kcas/default.nix b/pkgs/development/ocaml-modules/kcas/default.nix
index 707fdc095b58..35a54b7a0cb3 100644
--- a/pkgs/development/ocaml-modules/kcas/default.nix
+++ b/pkgs/development/ocaml-modules/kcas/default.nix
@@ -16,8 +16,6 @@ buildDunePackage rec {
   pname = "kcas";
   version = "0.7.0";
 
-  minimalOCamlVersion = "4.13.0";
-
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/kcas/releases/download/${version}/kcas-${version}.tbz";
     hash = "sha256-mo/otnkB79QdyVgLw1sZFfkR/Z/l15cRVfEYPPd6H5E=";
@@ -30,7 +28,7 @@ buildDunePackage rec {
     backoff
   ];
 
-  doCheck = !lib.versionAtLeast ocaml.version "5.4";
+  doCheck = lib.versionAtLeast ocaml.version "5.1" && !lib.versionAtLeast ocaml.version "5.4";
   nativeCheckInputs = [ mdx.bin ];
   checkInputs = [
     alcotest
