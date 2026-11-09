From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topiary: add aws-lc
Date: Mon, 09 Nov 2026 05:48:21 +0000
Message-ID: <585268.patch.7f4c3a697ba8@nixpkgs.nixlore.dev>
In-Reply-To: <585268@nixpkgs.nixlore.dev>
References: <585268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585268/commits/7f4c3a697ba822ad56fa5326e7af76be66010c46
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/topiary/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topiary/package.nix b/pkgs/by-name/to/topiary/package.nix
index a5bd43240bdb..fb89c5c7dda6 100644
--- a/pkgs/by-name/to/topiary/package.nix
+++ b/pkgs/by-name/to/topiary/package.nix
@@ -3,7 +3,9 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  aws-lc,
   installShellFiles,
+  pkg-config,
   versionCheckHook,
   nix-update-script,
 }:
@@ -21,7 +23,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1WKKIVCRM0DLk2RyWObVfb+F2ixH5dxEoODoO458pXU=";
 
-  nativeBuildInputs = [ installShellFiles ];
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs = [
+    aws-lc
+  ];
+
+  env = {
+    TOPIARY_LANGUAGE_DIR = "${placeholder "out"}/share/queries";
+  };
 
   cargoBuildFlags = [
     "-p"
@@ -45,8 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
 
-  env.TOPIARY_LANGUAGE_DIR = "${placeholder "out"}/share/queries";
-
   postInstall = ''
     mkdir -p $out/share/queries
     cp -R topiary-queries/queries/. $out/share/queries/
