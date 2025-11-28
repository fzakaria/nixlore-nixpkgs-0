From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uuuu: 0.3.0 -> 0.4.0
Date: Fri, 28 Nov 2025 13:47:36 +0000
Message-ID: <465949.patch.55ff87900987@nixpkgs.nixlore.dev>
In-Reply-To: <465949@nixpkgs.nixlore.dev>
References: <465949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465949/commits/55ff879009875eadaaea6576dbda6bcc4433ac00
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/uuuu/default.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uuuu/default.nix b/pkgs/development/ocaml-modules/uuuu/default.nix
index 8965114543e7..5311e5731705 100644
--- a/pkgs/development/ocaml-modules/uuuu/default.nix
+++ b/pkgs/development/ocaml-modules/uuuu/default.nix
@@ -1,32 +1,18 @@
 {
-  angstrom,
   buildDunePackage,
   fetchurl,
-  findlib,
   lib,
-  ocaml,
-  re,
 }:
 
 buildDunePackage rec {
   pname = "uuuu";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchurl {
     url = "https://github.com/mirage/uuuu/releases/download/v${version}/uuuu-${version}.tbz";
-    sha256 = "sha256:19n39yc7spgzpk9i70r0nhkwsb0bfbvbgpf8d863p0a3wgryhzkb";
+    hash = "sha256-5+GNk9s36ZocrAjuvlDIiQTq6WF9q0M8j3h/TakrGSg=";
   };
 
-  postPatch = ''
-    substituteInPlace src/dune --replace 'ocaml} ' \
-      'ocaml} -I ${findlib}/lib/ocaml/${ocaml.version}/site-lib '
-  '';
-
-  nativeBuildInputs = [ findlib ];
-
-  buildInputs = [ angstrom ];
-
-  checkInputs = [ re ];
   doCheck = true;
 
   duneVersion = "3";
