From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] ocamlPackages.trace: 0.5 -> 0.12
Date: Fri, 26 Jun 2026 13:05:40 +0000
Message-ID: <535648.patch.2ed2f3cd6c38@nixpkgs.nixlore.dev>
In-Reply-To: <535648@nixpkgs.nixlore.dev>
References: <535648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535648/commits/2ed2f3cd6c38c7e0f0b9692e6abbe5b04a50a202
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/trace/default.nix           | 21 ++++++++++---------
 pkgs/development/ocaml-modules/trace/tef.nix  |  7 +------
 2 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/ocaml-modules/trace/default.nix b/pkgs/development/ocaml-modules/trace/default.nix
index dbc492efee40..e1122f9320c4 100644
--- a/pkgs/development/ocaml-modules/trace/default.nix
+++ b/pkgs/development/ocaml-modules/trace/default.nix
@@ -1,25 +1,26 @@
 {
   lib,
-  fetchurl,
+  fetchFromGitHub,
   buildDunePackage,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "trace";
-  version = "0.5";
+  version = "0.12";
 
-  minimalOCamlVersion = "4.07";
+  __structuredAttrs = true;
 
-  src = fetchurl {
-    url = "https://github.com/c-cube/ocaml-trace/releases/download/v${version}/trace-${version}.tbz";
-    hash = "sha256-l0NvWPGBd1WR+b50WXEYfptuCUjda8MlZ/o5YngRNIg=";
+  src = fetchFromGitHub {
+    owner = "ocaml-tracing";
+    repo = "ocaml-trace";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9XWimCLsBpLZ0TtPzWYs4t8cEx/okRzKw4xNwCS0tfc=";
   };
 
   meta = {
     description = "Common interface for tracing/instrumentation libraries in OCaml";
     license = lib.licenses.mit;
-    homepage = "https://c-cube.github.io/ocaml-trace/";
+    homepage = "https://ocaml-tracing.github.io/ocaml-trace/";
     maintainers = [ lib.maintainers.vbgl ];
   };
-
-}
+})
diff --git a/pkgs/development/ocaml-modules/trace/tef.nix b/pkgs/development/ocaml-modules/trace/tef.nix
index 05a8280c2ac1..cbbb59a5be63 100644
--- a/pkgs/development/ocaml-modules/trace/tef.nix
+++ b/pkgs/development/ocaml-modules/trace/tef.nix
@@ -8,12 +8,7 @@ buildDunePackage {
   pname = "trace-tef";
   inherit (trace) src version;
 
-  # This removes the dependency on the “atomic” package
-  # (not available in nixpkgs)
-  # Said package for OCaml ≥ 4.12 is empty
-  postPatch = ''
-    substituteInPlace src/tef/dune --replace 'atomic ' ""
-  '';
+  __structuredAttrs = true;
 
   minimalOCamlVersion = "4.12";
 
