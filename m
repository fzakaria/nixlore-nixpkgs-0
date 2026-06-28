From: "luna5akura" <734514717@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] spotify-ad-muter: satisfy nixpkgs-vet requirements
Date: Sun, 28 Jun 2026 06:34:39 +0000
Message-ID: <536212.patch.b2bb8f1329b3@nixpkgs.nixlore.dev>
In-Reply-To: <536212@nixpkgs.nixlore.dev>
References: <536212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536212/commits/b2bb8f1329b3d2bb4237244e74e15153a17083c4
X-GitHub-Login: Luna5akura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable strictDeps and structured attrs for the new package. Install the wrapped script explicitly so its shebang is fixed before makeWrapper creates the public executable.

Tested with:
- nix-build -A spotify-ad-muter --option substitute false
- nix-build -A spotify-ad-muter.tests.smoke --option substitute false

Assisted-by: Codex (GPT-5)
---
 pkgs/by-name/sp/spotify-ad-muter/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spotify-ad-muter/package.nix b/pkgs/by-name/sp/spotify-ad-muter/package.nix
index 4f2a96e45916..3a7261d37987 100644
--- a/pkgs/by-name/sp/spotify-ad-muter/package.nix
+++ b/pkgs/by-name/sp/spotify-ad-muter/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenvNoCC,
+  bash,
   makeWrapper,
   runCommand,
   nixosTests,
@@ -14,6 +15,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "spotify-ad-muter";
   version = "1.0.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = ./spotify-ad-muter.sh;
   dontUnpack = true;
 
@@ -29,9 +33,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm755 $src $out/bin/spotify-ad-muter
-    patchShebangs $out/bin/spotify-ad-muter
-    wrapProgram $out/bin/spotify-ad-muter \
+    install -Dm755 $src $out/bin/.spotify-ad-muter-wrapped
+    substituteInPlace $out/bin/.spotify-ad-muter-wrapped \
+      --replace-fail "#!/usr/bin/env bash" "#!${lib.getExe bash}"
+    makeWrapper $out/bin/.spotify-ad-muter-wrapped $out/bin/spotify-ad-muter \
       --prefix PATH : ${lib.makeBinPath finalAttrs.runtimeInputs}
 
     runHook postInstall
