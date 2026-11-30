From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nam-shub-of-enki: run hooks in {build,check,install}Phase
Date: Mon, 30 Nov 2026 10:49:25 +0000
Message-ID: <595508.patch.e21dfe9f23db@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508/commits/e21dfe9f23db061ac66d4cbe7df64205fe72793a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f8a4dd9bb81d6a7648a2fc797cc9d6fffd1cd3b)
---
 pkgs/by-name/na/nam-shub-of-enki/package.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
index 819af3254b7b..bc7a384462aa 100644
--- a/pkgs/by-name/na/nam-shub-of-enki/package.nix
+++ b/pkgs/by-name/na/nam-shub-of-enki/package.nix
@@ -63,13 +63,29 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
-  buildPhase = "just build code";
+  buildPhase = ''
+    runHook preBuild
 
-  checkPhase = "just build tests";
+    just build code
+
+    runHook postBuild
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+
+    just build tests
+
+    runHook postCheck
+  '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out
     cp -prd out/* $out/
+
+    runHook postInstall
   '';
 
   passthru.updateScript = _experimental-update-script-combinators.sequence [
