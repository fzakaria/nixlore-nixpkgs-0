From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sidplayfp: Make passthru.tests.version check more precise
Date: Tue, 24 Feb 2026 23:36:48 +0000
Message-ID: <493845.patch.fa80b68d50b9@nixpkgs.nixlore.dev>
In-Reply-To: <493845@nixpkgs.nixlore.dev>
References: <493845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493845/commits/fa80b68d50b9e05856baacb13c9baa03784b98ca
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sidplayfp/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/si/sidplayfp/package.nix b/pkgs/by-name/si/sidplayfp/package.nix
index 1be50ef68557..d6239612262f 100644
--- a/pkgs/by-name/si/sidplayfp/package.nix
+++ b/pkgs/by-name/si/sidplayfp/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchFromGitHub,
   gitUpdater,
+  runCommand,
   testers,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
@@ -10,6 +11,7 @@
   pulseSupport ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
   libsidplayfp,
+  makeWrapper,
   out123Support ? stdenv.hostPlatform.isDarwin,
   mpg123,
   perl,
@@ -56,7 +58,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
+      package =
+        # sidplayfp prints its own version + libsidplayfp version, lets isolate just the one we care about
+        runCommand "sidplayfp-print-version"
+          {
+            inherit (finalAttrs.finalPackage) pname version meta;
+            nativeBuildInputs = [ makeWrapper ];
+          }
+          ''
+            makeWrapper ${lib.getExe finalAttrs.finalPackage} $out/bin/${finalAttrs.finalPackage.meta.mainProgram} \
+              --append-flags '| head -n1'
+          '';
     };
     updateScript = gitUpdater {
       rev-prefix = "v";
