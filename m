From: "Julien Girard-Satabin" <julien.girard2@cea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] why3: 1.8.2 -> 1.9.0
Date: Mon, 30 Nov 2026 12:22:06 +0000
Message-ID: <595536.patch.c6bb4525a99e@nixpkgs.nixlore.dev>
In-Reply-To: <595536@nixpkgs.nixlore.dev>
References: <595536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595536/commits/c6bb4525a99e179f326c188e9112c23a3aaa026d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.inria.fr/why3/why3/-/blob/master/CHANGES.md?ref_type=heads#version-190-october-19-2026
(cherry picked from commit 1ffa20e4a1fa8b9eff174defce4e266a8945e4a9)
---
 pkgs/applications/science/logic/why3/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/logic/why3/default.nix b/pkgs/applications/science/logic/why3/default.nix
index 62b81678fec5..8e5b54b3cd1e 100644
--- a/pkgs/applications/science/logic/why3/default.nix
+++ b/pkgs/applications/science/logic/why3/default.nix
@@ -11,6 +11,7 @@
   version ? "1.8.2",
   ideSupport ? true,
   wrapGAppsHook3,
+  dune,
 }:
 
 stdenv.mkDerivation rec {
@@ -21,6 +22,7 @@ stdenv.mkDerivation rec {
     url = "https://why3.gitlabpages.inria.fr/releases/${pname}-${version}.tar.gz";
     hash =
       {
+        "1.9.0" = "sha256-VXmTFiFGyRZwCCLVPo+3V/bwPgbSILLI+5alc98PpKk=";
         "1.8.2" = "sha256-t9ES7dW8zmvM4AI9K8g06yrhocQteupE/6Ek1km1C+o=";
         "1.7.2" = "sha256-VaSG/FiO2MDdSSFXGJJrIylQx0LPwtT8AF7TpPVZhCQ=";
         "1.6.0" = "sha256-hFvM6kHScaCtcHCc6Vezl9CR7BFbiKPoTEh7kj0ZJxw=";
@@ -31,7 +33,7 @@ stdenv.mkDerivation rec {
   strictDeps = true;
 
   nativeBuildInputs =
-    lib.optional ideSupport wrapGAppsHook3
+    lib.optionals ideSupport [ wrapGAppsHook3 ]
     ++ (with ocamlPackages; [
       ocaml
       findlib
@@ -40,7 +42,8 @@ stdenv.mkDerivation rec {
     ++ [
       # Coq Support
       coqPackages.coq
-    ];
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "1.9.0") [ dune ];
 
   buildInputs =
     with ocamlPackages;
