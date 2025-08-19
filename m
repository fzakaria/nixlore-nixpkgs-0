From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gogh: fix dependencies
Date: Tue, 19 Aug 2025 12:58:27 +0000
Message-ID: <434984.patch.657a0becc4eb@nixpkgs.nixlore.dev>
In-Reply-To: <434984@nixpkgs.nixlore.dev>
References: <434984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434984/commits/657a0becc4ebb3d4648dff8e916def7b240301a2
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ensure `gogh` works in `nix-shell --pure`
---
 pkgs/by-name/go/gogh/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gogh/package.nix b/pkgs/by-name/go/gogh/package.nix
index e33a87955f32..be3588332e8d 100644
--- a/pkgs/by-name/go/gogh/package.nix
+++ b/pkgs/by-name/go/gogh/package.nix
@@ -2,11 +2,12 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   ncurses,
   bashNonInteractive,
   python3,
   rustpython,
+  ps,
   nix-update-script,
 }:
 
@@ -49,14 +50,21 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  propagatedUserEnvPkgs = [
+    bashNonInteractive
+    rustpython
+    ncurses
+    ps
+  ];
 
   installPhase = ''
     runHook preInstall
 
     mkdir --parents $out/lib
     cp --recursive {*.py,apply-colors.sh,installs,themes} $out/lib
-    install -Dm755 gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
+    install -D gogh.sh $out/bin/${finalAttrs.meta.mainProgram}
 
     runHook postInstall
   '';
@@ -64,9 +72,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/${finalAttrs.meta.mainProgram} \
       --set SCRIPT_PATH "$out/lib" \
-      --prefix PATH : "${lib.getBin bashNonInteractive}/bin" \
-      --prefix PATH : "${lib.getBin rustpython}/bin" \
-      --prefix PATH : "${lib.getBin ncurses}/bin" \
+      --suffix PATH : "${lib.makeBinPath finalAttrs.propagatedUserEnvPkgs}" \
       --prefix PATH : "${pythonEnv}/bin" \
       --prefix PYTHONPATH : "${pythonEnv}/${pythonEnv.sitePackages}"
   '';
