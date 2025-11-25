From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.ocaml-print-intf: small cleaning
Date: Tue, 25 Nov 2025 15:03:01 +0000
Message-ID: <464953.patch.06b6e6670d4f@nixpkgs.nixlore.dev>
In-Reply-To: <464953@nixpkgs.nixlore.dev>
References: <464953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464953/commits/06b6e6670d4fe4cf88614a0846274b7e24049ee0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a72350e9eae19804c4878fe9eec2491e5e4ead8e)
---
 .../ocaml-print-intf/default.nix              | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix b/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix
index 2073ae6962b1..21ce5510bd4a 100644
--- a/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix
+++ b/pkgs/development/ocaml-modules/ocaml-print-intf/default.nix
@@ -5,20 +5,16 @@
   dune-build-info,
   bos,
 }:
-let
-  author = "avsm";
+
+buildDunePackage (finalAttrs: {
   pname = "ocaml-print-intf";
   version = "1.2.0";
-in
-buildDunePackage rec {
-  inherit pname version;
-  useDune2 = true;
 
   src = fetchFromGitHub {
-    owner = author;
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0hw4gl7irarcywibdjqxmrga8f7yj52wgy7sc7n0wyy74jzxb8np";
+    owner = "avsm";
+    repo = "ocaml-print-intf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-16LVvyTHew7sYfr4x0WR/jikXq4dy7Yi9yyrHA99hEM=";
   };
 
   buildInputs = [
@@ -28,8 +24,8 @@ buildDunePackage rec {
 
   meta = {
     description = "Pretty print an OCaml cmi/cmt/cmti file in human-readable OCaml signature form";
-    homepage = "https://github.com/${author}/${pname}";
+    homepage = "https://github.com/avsm/ocaml-print-intf";
     license = lib.licenses.isc;
     maintainers = [ lib.maintainers.nerdypepper ];
   };
-}
+})
