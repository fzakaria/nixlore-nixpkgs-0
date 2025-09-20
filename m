From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.bdd: unstable-2022-07-14 -> 0.5
Date: Sat, 20 Sep 2025 20:20:38 +0000
Message-ID: <444764.patch.ac5215a85c82@nixpkgs.nixlore.dev>
In-Reply-To: <444764@nixpkgs.nixlore.dev>
References: <444764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444764/commits/ac5215a85c82c0d5656a0761e1c274158534a566
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/bdd/default.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bdd/default.nix b/pkgs/development/ocaml-modules/bdd/default.nix
index cc9306bb4552..b622de57ce99 100644
--- a/pkgs/development/ocaml-modules/bdd/default.nix
+++ b/pkgs/development/ocaml-modules/bdd/default.nix
@@ -5,33 +5,31 @@
   stdlib-shims,
 }:
 
-buildDunePackage {
+buildDunePackage rec {
   pname = "bdd";
-  version = "unstable-2022-07-14";
-
-  duneVersion = "3";
+  version = "0.5";
 
   src = fetchFromGitHub {
     owner = "backtracking";
     repo = "ocaml-bdd";
-    rev = "6d1b1d3c24e5784b87e599a00230ce652acb2dcc";
-    hash = "sha256-3mJZlAFQsI7AgrNQOe6N94CDfX5gXYqQBooV0jcoYEA=";
+    tag = version;
+    hash = "sha256-bhgKpo7gGkjbI75pzckfQulZnTstj6G5QcErLgIGneU=";
   };
 
   # Fix build with OCaml 4.02
   postPatch = ''
     substituteInPlace lib/bdd.ml \
-      --replace "Buffer.truncate Format.stdbuf 0;" "Buffer.clear Format.stdbuf;"
+      --replace-fail "Buffer.truncate Format.stdbuf 0;" "Buffer.clear Format.stdbuf;"
   '';
 
   propagatedBuildInputs = [
     stdlib-shims
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Quick implementation of a Binary Decision Diagrams (BDD) library for OCaml";
     homepage = "https://github.com/backtracking/ocaml-bdd";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ wegank ];
+    license = lib.licenses.lgpl21Only;
+    maintainers = with lib.maintainers; [ wegank ];
   };
 }
