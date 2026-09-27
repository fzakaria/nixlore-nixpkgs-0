From: "George Shammas" <george@shamm.as>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] ocamlPackages.asetmap: use buildTopkgPackage
Date: Sun, 27 Sep 2026 09:38:18 +0000
Message-ID: <567406.patch.1a416eea46f0@nixpkgs.nixlore.dev>
In-Reply-To: <567406@nixpkgs.nixlore.dev>
References: <567406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567406/commits/1a416eea46f01cb22b05100cc5543b7126aa3286
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

asetmap is built with topkg, not dune: it only used buildDunePackage to
inherit the build and install phases of topkg, which is what
buildTopkgPackage does. This also keeps it out of the upcoming output
split of buildDunePackage.

buildTopkgPackage doesn't support finalAttrs, so use rec like the other
packages built with it.

Assisted-by: Claude Code (Claude Opus 5.5)
Co-Authored-By: AI-George AI-Shammas <ai-georgyo@shamm.as>
---
 .../ocaml-modules/asetmap/default.nix         | 25 +++----------------
 1 file changed, 4 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/ocaml-modules/asetmap/default.nix b/pkgs/development/ocaml-modules/asetmap/default.nix
index 840cf7a5ae3a..23c4c7d957ea 100644
--- a/pkgs/development/ocaml-modules/asetmap/default.nix
+++ b/pkgs/development/ocaml-modules/asetmap/default.nix
@@ -1,35 +1,18 @@
 {
   lib,
   fetchurl,
-  buildDunePackage,
-  topkg,
-  findlib,
-  ocamlbuild,
-  ocaml,
+  buildTopkgPackage,
 }:
 
-buildDunePackage (finalAttrs: {
+buildTopkgPackage rec {
   pname = "asetmap";
   version = "0.8.1";
   src = fetchurl {
-    url = "https://github.com/dbuenzli/asetmap/archive/refs/tags/v${finalAttrs.version}.tar.gz";
+    url = "https://github.com/dbuenzli/asetmap/archive/refs/tags/v${version}.tar.gz";
     sha256 = "051ky0k62xp4inwi6isif56hx5ggazv4jrl7s5lpvn9cj8329frj";
   };
 
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    topkg
-    findlib
-    ocamlbuild
-    ocaml
-  ];
-  buildInputs = [ topkg ];
-
-  inherit (topkg) buildPhase installPhase;
-
   meta = {
-    inherit (ocaml.meta) platforms;
     license = lib.licenses.isc;
   };
-})
+}
