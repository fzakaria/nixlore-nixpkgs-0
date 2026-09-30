From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] ocamlPackages.ocp-indent: disable for OCaml < 4.11
Date: Wed, 30 Sep 2026 07:51:31 +0000
Message-ID: <568522.patch.56e5379bcd67@nixpkgs.nixlore.dev>
In-Reply-To: <568522@nixpkgs.nixlore.dev>
References: <568522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568522/commits/56e5379bcd676d6de9dc9ae143d8f364ed750aeb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/ocaml/ocp-indent/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/ocaml/ocp-indent/default.nix b/pkgs/development/tools/ocaml/ocp-indent/default.nix
index 32166f48ea53..aa921209813c 100644
--- a/pkgs/development/tools/ocaml/ocp-indent/default.nix
+++ b/pkgs/development/tools/ocaml/ocp-indent/default.nix
@@ -6,18 +6,18 @@
   findlib,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   version = "1.10.0";
   pname = "ocp-indent";
 
   src = fetchFromGitHub {
     owner = "OCamlPro";
     repo = "ocp-indent";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-BJBweeWcOuiu82rp+QoLZ0QvGHAXXOJ5wkycfaxVXJQ=";
   };
 
-  minimalOCamlVersion = "4.08";
+  minimalOCamlVersion = "4.11";
 
   buildInputs = [ cmdliner ];
   propagatedBuildInputs = [ findlib ];
@@ -29,4 +29,4 @@ buildDunePackage rec {
     license = lib.licenses.gpl3;
     maintainers = [ lib.maintainers.jirkamarsik ];
   };
-}
+})
