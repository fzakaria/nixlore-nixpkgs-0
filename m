From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fomp: 1.2.2 -> 1.2.4
Date: Mon, 18 Aug 2025 10:13:09 +0000
Message-ID: <434696.patch.4bd9e510b6dc@nixpkgs.nixlore.dev>
In-Reply-To: <434696@nixpkgs.nixlore.dev>
References: <434696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434696/commits/4bd9e510b6dcc872222d4b9c047f623e0dcd22c7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fomp/package.nix | 33 +++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/fo/fomp/package.nix b/pkgs/by-name/fo/fomp/package.nix
index ca56e9b2502a..4b69e283f860 100644
--- a/pkgs/by-name/fo/fomp/package.nix
+++ b/pkgs/by-name/fo/fomp/package.nix
@@ -1,31 +1,46 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
+  fetchpatch2,
   lv2,
+  lv2lint,
   pkg-config,
-  python3,
-  wafHook,
+  meson,
+  ninja,
 }:
 
 stdenv.mkDerivation rec {
   pname = "fomp";
-  version = "1.2.2";
+  version = "1.2.4";
 
-  src = fetchurl {
-    url = "https://download.drobilla.net/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-xnGijydiO3B7BjSlryFuH1j/OPio9hCYbniq2IXp2W8=";
+  src = fetchFromGitLab {
+    owner = "drobilla";
+    repo = "fomp";
+    tag = "v${version}";
+    hash = "sha256-8rkAV+RJS9vQV+9+swclAP0QBjBDT2tKeLWHxwpUrlk=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      url = "https://gitlab.com/drobilla/fomp/-/commit/f8e4e1e0b1abe3afd2ea17b13795bbe871fccece.patch";
+      hash = "sha256-uJpUwTEBOp0Zo7zKT9jekhtkg9okUvGTavLIQmNKutU=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
-    wafHook
+    meson
+    ninja
+    lv2lint
   ];
+
   buildInputs = [
     lv2
-    python3
   ];
 
+  strictDeps = true;
+
   meta = with lib; {
     homepage = "https://drobilla.net/software/fomp.html";
     description = "LV2 port of the MCP, VCO, FIL, and WAH plugins by Fons Adriaensen";
