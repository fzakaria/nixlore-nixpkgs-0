From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.ulex: use pname and version
Date: Sun, 12 Oct 2025 20:13:45 +0000
Message-ID: <451451.patch.7baa2e1792fd@nixpkgs.nixlore.dev>
In-Reply-To: <451451@nixpkgs.nixlore.dev>
References: <451451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451451/commits/7baa2e1792fd5380428223794ab5e19527275c36
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/ulex/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/ulex/default.nix b/pkgs/development/ocaml-modules/ulex/default.nix
index ac98285c101f..512be9b782f4 100644
--- a/pkgs/development/ocaml-modules/ulex/default.nix
+++ b/pkgs/development/ocaml-modules/ulex/default.nix
@@ -27,14 +27,14 @@ lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
   "ulex is not available for OCaml ${ocaml.version}"
 
   stdenv.mkDerivation
-  rec {
-    name = "ocaml${ocaml.version}-${pname}-${version}";
+  {
+    pname = "ocaml${ocaml.version}-${pname}";
     inherit (param) version;
 
     src = fetchFromGitHub {
-      owner = "whitequark";
+      owner = "ocaml-community";
       repo = pname;
-      rev = "v${version}";
+      rev = "v${param.version}";
       inherit (param) sha256;
     };
 
@@ -56,7 +56,7 @@ lib.throwIf (lib.versionAtLeast ocaml.version "5.0")
     ];
 
     meta = {
-      inherit (src.meta) homepage;
+      homepage = "https://opam.ocaml.org/packages/ulex/";
       description = "Lexer generator for Unicode and OCaml";
       license = lib.licenses.mit;
       inherit (ocaml.meta) platforms;
