From: "Vikingnope" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode: add hicolor icon
Date: Sun, 28 Dec 2025 10:57:57 +0000
Message-ID: <474772.patch.fae35fc77b02@nixpkgs.nixlore.dev>
In-Reply-To: <474772@nixpkgs.nixlore.dev>
References: <474772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474772/commits/fae35fc77b02cabcce875da9c9bfdaf7dc53d4ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 297da4a3ff93b73b6a686e6814799e37a5aa071c)
---
 pkgs/applications/editors/vscode/generic.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 2b4927b21eba..b7a82fef067c 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -56,6 +56,7 @@
   ripgrep,
   hasVsceSign ? false,
   patchVSCodePath ? true,
+  imagemagick,
 }:
 
 stdenv.mkDerivation (
@@ -247,6 +248,7 @@ stdenv.mkDerivation (
 
     nativeBuildInputs = [
       unzip
+      imagemagick
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       autoPatchelfHook
@@ -287,7 +289,13 @@ stdenv.mkDerivation (
           # These are named vscode.png, vscode-insiders.png, etc to match the name in upstream *.deb packages.
           + ''
             mkdir -p "$out/share/pixmaps"
-            cp "$out/lib/${libraryName}/resources/app/resources/linux/code.png" "$out/share/pixmaps/${iconName}.png"
+            icon_file="$out/lib/${libraryName}/resources/app/resources/linux/code.png"
+            cp "$icon_file" "$out/share/pixmaps/${iconName}.png"
+
+            # Dynamically determine size of icon and place in appropriate directory
+            size=$(identify -format "%wx%h" "$icon_file")
+            mkdir -p "$out/share/icons/hicolor/$size/apps"
+            cp "$icon_file" "$out/share/icons/hicolor/$size/apps/${iconName}.png"
           ''
         )
         # Override the previously determined VSCODE_PATH with the one we know to be correct
