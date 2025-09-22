From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] ocamlPackages.raven: propagate dependencies in meta package
Date: Mon, 22 Sep 2025 11:47:14 +0000
Message-ID: <445206.patch.d833743df4ff@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/d833743df4ffa41df05e3109f52b22648eeec5f1
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/raven/default.nix           | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
index 0c16f8b16a1a..9b3e6e0ccaa1 100644
--- a/pkgs/development/ocaml-modules/raven/default.nix
+++ b/pkgs/development/ocaml-modules/raven/default.nix
@@ -2,6 +2,15 @@
   lib,
   fetchFromGitHub,
   buildDunePackage,
+  raven-fehu,
+  raven-hugin,
+  raven-kaun,
+  raven-nx,
+  raven-nx-datasets,
+  raven-rune,
+  raven-saga,
+  raven-sowilo,
+  raven-talon,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -20,6 +29,18 @@ buildDunePackage (finalAttrs: {
     rm -r $sourceRoot/{book,www}
   '';
 
+  propagatedBuildInputs = [
+    raven-fehu
+    raven-hugin
+    raven-kaun
+    raven-nx
+    raven-nx-datasets
+    raven-rune
+    raven-saga
+    raven-sowilo
+    raven-talon
+  ];
+
   meta = {
     description = "Meta package for the Raven ML ecosystem";
     longDistancePrefix = ''
