From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nam-shub-of-enki: run hooks in {build,check,install}Phase
Date: Sat, 28 Nov 2026 19:07:13 +0000
Message-ID: <594673.patch.9f8a4dd9bb81@nixpkgs.nixlore.dev>
In-Reply-To: <594673@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673/commits/9f8a4dd9bb81d6a7648a2fc797cc9d6fffd1cd3b
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
