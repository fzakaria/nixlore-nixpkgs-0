From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rad-key: 0.1.1 -> 0.2.0
Date: Thu, 27 Aug 2026 19:29:47 +0000
Message-ID: <557140.patch.7b7ae20fbf07@nixpkgs.nixlore.dev>
In-Reply-To: <557140@nixpkgs.nixlore.dev>
References: <557140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557140/commits/7b7ae20fbf07eb936efb45d3d070243ab8a5cf34
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x/tree/CHANGELOG.md
---
 pkgs/by-name/ra/rad-key/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/rad-key/package.nix b/pkgs/by-name/ra/rad-key/package.nix
index 7062fd24d08f..bd61d293bed6 100644
--- a/pkgs/by-name/ra/rad-key/package.nix
+++ b/pkgs/by-name/ra/rad-key/package.nix
@@ -1,23 +1,32 @@
 {
   lib,
-  rustPlatform,
+  stdenvNoCC,
   fetchFromRadicle,
+  zig_0_16,
   versionCheckHook,
 }:
 
-rustPlatform.buildRustPackage (finalAttrs: {
+let
+  zig = zig_0_16;
+in
+
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rad-key";
-  version = "0.1.1";
+  version = "0.2.0";
+
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromRadicle {
     seed = "radicle.defelo.de";
     repo = "zFF3JpT1VrrsDYogDPtVZMHw6P4x";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-0lPVkgBHfIG4fF/JuEnRznnHR9VaX91UBjmHqoFj2rk=";
+    hash = "sha256-l0PJo8unFWgBu+0NofjjryWsQx3RcT0oPHe/j2YEZW0=";
   };
 
-  cargoHash = "sha256-W/4h+hvsmydZim4HrylLWADINRcwP8cOgoBtPbuSxKY=";
+  nativeBuildInputs = [ zig ];
+
+  doCheck = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
@@ -27,6 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Convert between Radicle identities and public SSH keys";
     homepage = "https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x";
+    changelog = "https://radicle.defelo.de/nodes/radicle.defelo.de/rad:zFF3JpT1VrrsDYogDPtVZMHw6P4x/tree/CHANGELOG.md";
     license = lib.licenses.mit;
     teams = [ lib.teams.radicle ];
     mainProgram = "rad-key";
