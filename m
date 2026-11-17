From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] omd: 1.3.4 -> 2.0.0.alpha4
Date: Tue, 17 Nov 2026 13:42:13 +0000
Message-ID: <589518.patch.9f8631347a46@nixpkgs.nixlore.dev>
In-Reply-To: <589518@nixpkgs.nixlore.dev>
References: <589518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589518/commits/9f8631347a468ad3e83f65ac8407fbfbdf57b221
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ocaml-community/omd/releases/tag/2.0.0.alpha4
---
 .../development/ocaml-modules/omd/default.nix | 36 ++++++++++++++++---
 1 file changed, 31 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/omd/default.nix b/pkgs/development/ocaml-modules/omd/default.nix
index 1a6e5de2a1f8..a6c909c5448f 100644
--- a/pkgs/development/ocaml-modules/omd/default.nix
+++ b/pkgs/development/ocaml-modules/omd/default.nix
@@ -2,23 +2,49 @@
   lib,
   buildDunePackage,
   fetchurl,
+  uunf,
+  uutf,
+  uucp,
+  dune-build-info,
+  ppx_expect,
+  version ? "1.3.2",
 }:
 
 buildDunePackage (finalAttrs: {
   pname = "omd";
-  version = "1.3.2";
+  version = version;
 
-  minimalOCamlVersion = "4.03";
+  minimalOCamlVersion =
+    {
+      "2.0.0.alpha4" = "4.13";
+      "1.3.2" = "4.03";
+
+    }
+    ."${version}";
 
   src = fetchurl {
-    url = "https://github.com/ocaml/omd/releases/download/${finalAttrs.version}/omd-${finalAttrs.version}.tbz";
-    hash = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
+    url = "https://github.com/ocaml/omd/releases/download/${version}/omd-${version}.tbz";
+    sha256 =
+      {
+        "2.0.0.alpha4" = "sha256-k5aWl4dbAFuCJebTR10SluxF6YaAu9IZRcmkv2pi3xw=";
+        "1.3.2" = "sha256-YCPhZCYx8I9njrVyWCCHnte7Wj/+53fN7evCjB+F+ts=";
+      }
+      ."${version}";
   };
 
-  preBuild = ''
+  preBuild = lib.optionalString (!lib.versionAtLeast finalAttrs.version "2.0.0.alpha4") ''
     substituteInPlace src/dune --replace "bytes)" ")"
   '';
 
+  buildInputs = lib.optionals (lib.versionAtLeast finalAttrs.version "2.0.0.alpha4") [
+    dune-build-info
+    uunf
+    uucp
+    uutf
+  ];
+  doCheck = lib.versionAtLeast finalAttrs.version "2.0.0.alpha4";
+  checkInputs = lib.optionals (lib.versionAtLeast finalAttrs.version "2.0.0.alpha4") [ ppx_expect ];
+
   meta = {
     description = "Extensible Markdown library and tool in OCaml";
     homepage = "https://github.com/ocaml/omd";
