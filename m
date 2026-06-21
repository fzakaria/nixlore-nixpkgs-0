From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {lomiri,lomiri-qt6}.lomiri-wallpapers: 20.04.0 -> 20.04.1
Date: Sun, 21 Jun 2026 23:43:01 +0000
Message-ID: <534081.patch.2364ca3923fd@nixpkgs.nixlore.dev>
In-Reply-To: <534081@nixpkgs.nixlore.dev>
References: <534081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534081/commits/2364ca3923fd064b7437272082c001b61da88ade
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lomiri/data/lomiri-wallpapers/default.nix | 21 ++++++++++---------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
index 9a49f77d8f1c..51d6f9e0a3a4 100644
--- a/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
+++ b/pkgs/desktops/lomiri/data/lomiri-wallpapers/default.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "lomiri-wallpapers";
-  version = "20.04.0";
+  version = "20.04.1";
 
   src = fetchFromGitLab {
     owner = "ubports";
     repo = "development/core/lomiri-wallpapers";
     rev = finalAttrs.version;
-    hash = "sha256-n8+vY+MPVqW6s5kSo4aEtGZv1AsjB3nNEywbmcNWfhI=";
+    hash = "sha256-NttA+je2jbE0q0EXZ5PSxrpB0ijRbqpSq0N0GCWEzJk=";
   };
 
   dontConfigure = true;
@@ -23,15 +23,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/share
-
-    # release-specific wallpapers
+  ''
+  # release-specific wallpapers
+  + ''
     cp -r ${lib.versions.majorMinor finalAttrs.version} $out/share/wallpapers
-    rm $out/share/wallpapers/.placeholder
-
-    # eternal hardwired fallback/default
-    install -Dm644 {.,$out/share/wallpapers}/warty-final-ubuntu.png
-    ln -s warty-final-ubuntu.png $out/share/wallpapers/lomiri-default-background.png
-
+  ''
+  # default
+  + ''
+    install -Dm644 {.,$out/share/wallpapers}/lomiri-default-background.png
+  ''
+  + ''
     runHook postInstall
   '';
 
