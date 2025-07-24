From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alsa-lib: remove use of with lib;
Date: Thu, 24 Jul 2025 14:10:52 +0000
Message-ID: <428067.patch.7f1ff6b97628@nixpkgs.nixlore.dev>
In-Reply-To: <428067@nixpkgs.nixlore.dev>
References: <428067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428067/commits/7f1ff6b97628b0b4b0ab0b118e7916932ae9617d
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alsa-lib/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 9615879f81f3..992844fc83df 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
-  meta = with lib; {
+  meta = {
     homepage = "http://www.alsa-project.org/";
     description = "ALSA, the Advanced Linux Sound Architecture libraries";
     mainProgram = "aserver";
@@ -48,12 +48,12 @@ stdenv.mkDerivation (finalAttrs: {
       MIDI functionality to the Linux-based operating system.
     '';
 
-    license = licenses.lgpl21Plus;
+    license = lib.licenses.lgpl21Plus;
     pkgConfigModules = [
       "alsa"
       "alsa-topology"
     ];
-    platforms = platforms.linux ++ platforms.freebsd;
-    maintainers = with maintainers; [ l-as ];
+    platforms = with lib.platforms; linux ++ freebsd;
+    maintainers = with lib.maintainers; [ l-as ];
   };
 })
