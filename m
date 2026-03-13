From: "Ian Holloway" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rpi-imager: add darwin bundle test
Date: Fri, 13 Mar 2026 22:54:16 +0000
Message-ID: <499700.patch.a3cf0fb494f9@nixpkgs.nixlore.dev>
In-Reply-To: <499700@nixpkgs.nixlore.dev>
References: <499700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499700/commits/a3cf0fb494f961ed39c766886bbae91612aa6092
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpi-imager/package.nix | 23 +++++++++++++++++++----
 1 file changed, 19 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rp/rpi-imager/package.nix b/pkgs/by-name/rp/rpi-imager/package.nix
index 99c58582e9d3..ac9ddc13cbb3 100644
--- a/pkgs/by-name/rp/rpi-imager/package.nix
+++ b/pkgs/by-name/rp/rpi-imager/package.nix
@@ -11,6 +11,7 @@
   nix-update-script,
   pkg-config,
   qt6,
+  runCommand,
   testers,
   wrapGAppsHook4,
   writeShellScriptBin,
@@ -146,10 +147,24 @@ stdenv.mkDerivation (
     env.LANG = "C.UTF-8";
 
     passthru = {
-      tests.version = testers.testVersion {
-        package = finalAttrs.finalPackage;
-        command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
-        version = "v${finalAttrs.version}";
+      tests = {
+        version = testers.testVersion {
+          package = finalAttrs.finalPackage;
+          command = "QT_QPA_PLATFORM=offscreen rpi-imager --version";
+          version = "v${finalAttrs.version}";
+        };
+      }
+      // lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+        bundle =
+          runCommand "${finalAttrs.pname}-bundle-test"
+            {
+              nativeBuildInputs = [ finalAttrs.finalPackage ];
+            }
+            ''
+              test -d ${finalAttrs.finalPackage}/Applications/rpi-imager.app
+              test -x ${finalAttrs.finalPackage}/bin/rpi-imager
+              touch $out
+            '';
       };
       updateScript = nix-update-script { };
     };
