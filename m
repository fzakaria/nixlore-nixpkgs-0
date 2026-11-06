From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alsa-tools: use postFixup
Date: Fri, 06 Nov 2026 10:04:00 +0000
Message-ID: <583957.patch.69e92d9b9615@nixpkgs.nixlore.dev>
In-Reply-To: <583957@nixpkgs.nixlore.dev>
References: <583957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583957/commits/69e92d9b9615cf9ea4a103591ad71ff2d6b5079f
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting fixupPhase replaces the default one, so nothing got stripped or patched. That saves 157 MiB, and bashNonInteractive in buildInputs gets ld10k1d's shebang patched. sbin also moves to bin, with a symlink. gcc stays in the closure for now, through fltk.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/al/alsa-tools/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/al/alsa-tools/package.nix b/pkgs/by-name/al/alsa-tools/package.nix
index 970262409412..695b59121882 100644
--- a/pkgs/by-name/al/alsa-tools/package.nix
+++ b/pkgs/by-name/al/alsa-tools/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   alsa-lib,
+  bashNonInteractive,
   fltk_1_3,
   gtk3,
   gtk4,
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     alsa-lib
+    bashNonInteractive
     gtk3
     gtk4
     psmisc
@@ -99,13 +101,9 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  fixupPhase = ''
-    runHook preFixup
-
+  postFixup = ''
     wrapProgram $out/bin/hdajackretask \
       --prefix PATH : ${lib.makeBinPath [ psmisc ]}
-
-    runHook postFixup
   '';
 
   meta = {
