From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.visitors:_20250212_=E2=86=92_20251010?=
Date: Thu, 16 Oct 2025 04:50:27 +0000
Message-ID: <452475.patch.74c2ce699515@nixpkgs.nixlore.dev>
In-Reply-To: <452475@nixpkgs.nixlore.dev>
References: <452475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452475/commits/74c2ce699515ceffdd8c0616768c97c39777ad75
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/visitors/default.nix         | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/visitors/default.nix b/pkgs/development/ocaml-modules/visitors/default.nix
index b4459cfaae65..5eaf5eb853ee 100644
--- a/pkgs/development/ocaml-modules/visitors/default.nix
+++ b/pkgs/development/ocaml-modules/visitors/default.nix
@@ -5,22 +5,26 @@
   ppxlib,
   ppx_deriving,
   result,
+  version ? if lib.versionAtLeast ppxlib.version "0.36" then "20251010" else "20250212",
 }:
 
-buildDunePackage rec {
+buildDunePackage {
   pname = "visitors";
-  version = "20250212";
-
-  duneVersion = "3";
+  inherit version;
 
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitLab {
     owner = "fpottier";
-    repo = pname;
-    rev = version;
+    repo = "visitors";
+    tag = version;
     domain = "gitlab.inria.fr";
-    sha256 = "sha256-AFD4+vriwVGt6lzDyIDuIMadakcgB4j235yty5qqFgQ=";
+    hash =
+      {
+        "20250212" = "sha256-AFD4+vriwVGt6lzDyIDuIMadakcgB4j235yty5qqFgQ=";
+        "20251010" = "sha256-3CHXECMHf/UWtLvy7fiOaxx6EizRRtm9HpqRxcRjH3I=";
+      }
+      ."${version}";
   };
 
   propagatedBuildInputs = [
