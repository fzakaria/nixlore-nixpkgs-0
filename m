From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mirrord: modernize
Date: Thu, 20 Aug 2026 05:27:37 +0000
Message-ID: <554599.patch.6ff95e4622b4@nixpkgs.nixlore.dev>
In-Reply-To: <554599@nixpkgs.nixlore.dev>
References: <554599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554599/commits/6ff95e4622b49c5810b1d6967c725079296e41cc
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mi/mirrord/package.nix | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mi/mirrord/package.nix b/pkgs/by-name/mi/mirrord/package.nix
index ce8e406c3b51..038466de6c4a 100644
--- a/pkgs/by-name/mi/mirrord/package.nix
+++ b/pkgs/by-name/mi/mirrord/package.nix
@@ -2,9 +2,8 @@
   lib,
   stdenv,
   fetchurl,
-  testers,
-  mirrord,
   autoPatchelfHook,
+  versionCheckHook,
 }:
 
 let
@@ -14,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "mirrord";
   version = manifest.version;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl (manifest.assets.${stdenv.hostPlatform.system});
 
   dontUnpack = true;
@@ -29,15 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -D $src $out/bin/mirrord
+
+    runHook postInstall
   '';
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = mirrord;
-    };
-    updateScript = ./update.py;
-  };
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = ./update.py;
 
   meta = {
     description = "Run local processes in the context of Kubernetes environment";
