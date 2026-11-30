From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sndio: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 06:35:19 +0000
Message-ID: <595409.patch.86b18c551312@nixpkgs.nixlore.dev>
In-Reply-To: <595409@nixpkgs.nixlore.dev>
References: <595409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595409/commits/86b18c5513121b4eeb4c5dfccaae110bfa2da82a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sn/sndio/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/sndio/package.nix b/pkgs/by-name/sn/sndio/package.nix
index 96be144f53d0..122e89cb08ad 100644
--- a/pkgs/by-name/sn/sndio/package.nix
+++ b/pkgs/by-name/sn/sndio/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   fixDarwinDylibNames,
   gitUpdater,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,9 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
   # does not provide --disable-static
   dontDisableStatic = true;
 
-  passthru.updateScript = gitUpdater {
-    url = "https://sndio.org/git/sndio";
-    rev-prefix = "v";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru = {
+    updateScript = gitUpdater {
+      url = "https://sndio.org/git/sndio";
+      rev-prefix = "v";
+    };
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -38,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Small audio and MIDI framework part of the OpenBSD project";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
+    pkgConfigModules = [ "sndio" ];
   };
 })
