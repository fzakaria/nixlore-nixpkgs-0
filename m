From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] kanata: add darwinDriver output based on sources
Date: Sun, 21 Sep 2025 12:07:17 +0000
Message-ID: <444944.patch.cd98a4732e85@nixpkgs.nixlore.dev>
In-Reply-To: <444944@nixpkgs.nixlore.dev>
References: <444944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444944/commits/cd98a4732e85ed7cf3f4b371de184acad234fe62
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kanata/package.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ka/kanata/package.nix b/pkgs/by-name/ka/kanata/package.nix
index 0290d48346d3..3f807ffa8774 100644
--- a/pkgs/by-name/ka/kanata/package.nix
+++ b/pkgs/by-name/ka/kanata/package.nix
@@ -4,20 +4,23 @@
   apple-sdk_13,
   darwinMinVersionHook,
   rustPlatform,
+  runCommand,
+  karabiner-dk,
   fetchFromGitHub,
   versionCheckHook,
   nix-update-script,
   writeShellScriptBin,
+  jq,
   withCmd ? false,
 }:
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kanata";
   version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "jtroo";
     repo = "kanata";
-    rev = "v${version}";
+    rev = "v${finalAttrs.version}";
     sha256 = "sha256-xxAIwiwCQugDXpWga9bQ9ZGfem46rwDlmf64dX/tw7g=";
   };
 
@@ -33,7 +36,6 @@ rustPlatform.buildRustPackage rec {
       echo 'ProductVersion: 13.0'
     '')
   ];
-
   buildFeatures = lib.optional withCmd "cmd";
 
   postInstall = ''
@@ -47,6 +49,17 @@ rustPlatform.buildRustPackage rec {
 
   passthru = {
     updateScript = nix-update-script { };
+    darwinDriver = lib.optional stdenv.hostPlatform.isDarwin (
+      karabiner-dk.override ({
+        driver-version = builtins.readFile "${
+          runCommand "darwin-driver-version" { } ''
+            DRIVER_FOLDER="$(find "${finalAttrs.cargoDeps}" -type d -name "karabiner-driverkit-*" )"
+            cat "$DRIVER_FOLDER/c_src/Karabiner-DriverKit-VirtualHIDDevice/version.json" | ${lib.getExe jq} --raw-output .package_version | tr -d '\n' > $out
+          ''
+
+        }";
+      })
+    );
   };
 
   meta = with lib; {
@@ -60,4 +73,4 @@ rustPlatform.buildRustPackage rec {
     platforms = platforms.unix;
     mainProgram = "kanata";
   };
-}
+})
