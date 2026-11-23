From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.elpi:_4.0.1_=E2=86=92_4.1.1?=
Date: Mon, 23 Nov 2026 06:16:49 +0000
Message-ID: <591984.patch.ebc63c55e359@nixpkgs.nixlore.dev>
In-Reply-To: <591984@nixpkgs.nixlore.dev>
References: <591984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591984/commits/ebc63c55e3599a5fda4236197aafe1d778a60b4f
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/elpi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/elpi/default.nix b/pkgs/development/ocaml-modules/elpi/default.nix
index 4e9feee8257e..9dfb041d8968 100644
--- a/pkgs/development/ocaml-modules/elpi/default.nix
+++ b/pkgs/development/ocaml-modules/elpi/default.nix
@@ -3,6 +3,7 @@
   buildDunePackage,
   camlp5,
   ocaml,
+  findlib,
   menhir,
   menhirLib,
   atdgen,
@@ -16,7 +17,7 @@
   ppx_deriving_0_33,
   ppx_optcomp,
   rocqPackages,
-  version ? if lib.versionAtLeast ocaml.version "4.13" then "4.0.1" else "1.20.0",
+  version ? if lib.versionAtLeast ocaml.version "4.13" then "4.1.1" else "1.20.0",
 }:
 
 let
@@ -28,6 +29,7 @@ in
 
 let
   fetched = rocqPackages.metaFetch {
+    release."4.1.1".hash = "sha256-B8200zPmJ+V2RO5F5D7fqkogHSHvr9iSLo5eDUZJ+2g=";
     release."4.0.1".hash = "sha256-jtWC3orRI2S/QEiF0NHUYz20MPO0nxePJrvp7s9fDi8=";
     release."3.9.2".hash = "sha256-aagDRp1wKfz7lOpM7fOezX8Tr5Dln2nn9ciWdPVwd8E=";
     release."3.8.0".hash = "sha256-hMJ9CX0CRHiWRDHM8t8oWvKSRip9Z0OyyKX4vV8vDNQ=";
@@ -92,6 +94,7 @@ buildDunePackage {
     stdlib-shims
   ]
   ++ (if lib.versionAtLeast version "1.15" || version == "dev" then [ menhirLib ] else [ camlp5 ])
+  ++ (lib.optionals (lib.versionAtLeast version "4.1.0" || version == "dev") [ findlib ])
   ++ (
     if lib.versionAtLeast version "2.0.7" || version == "dev" then
       [
