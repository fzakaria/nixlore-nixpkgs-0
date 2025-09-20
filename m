From: "Ivy Pierlot" <willp@Outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karabiner-elements: fix notarization
Date: Sat, 20 Sep 2025 12:39:06 +0000
Message-ID: <444622.patch.ff7a25fd8b11@nixpkgs.nixlore.dev>
In-Reply-To: <444622@nixpkgs.nixlore.dev>
References: <444622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444622/commits/ff7a25fd8b119f52a8a1eefedbd69eb8dc203b02
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

needed for it to actually work and for the driver to not be broken
---
 pkgs/by-name/ka/karabiner-elements/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ka/karabiner-elements/package.nix b/pkgs/by-name/ka/karabiner-elements/package.nix
index 1377ccd15a08..a76d7c068535 100644
--- a/pkgs/by-name/ka/karabiner-elements/package.nix
+++ b/pkgs/by-name/ka/karabiner-elements/package.nix
@@ -40,6 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = ".";
 
+  dontFixup = true; # notarization breaks if fixup is enabled
+
   postPatch = ''
     shopt -s globstar
     for f in *.pkg/Library/**/Launch{Agents,Daemons}/*.plist; do
@@ -54,6 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
     cp -R Karabiner-DriverKit-VirtualHIDDevice.pkg/Applications Karabiner-DriverKit-VirtualHIDDevice.pkg/Library $driver
 
     cp "$out/Library/Application Support/org.pqrs/Karabiner-Elements/package-version" "$out/Library/Application Support/org.pqrs/Karabiner-Elements/version"
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    find $out -type f -name '._embedded.provisionprofile' -exec rm -rf {} \;
+    find $out -type f -name '._000-KarabinerElements.png' -exec rm -rf {} \;
+    find $driver -type f -name '._embedded.provisionprofile' -exec rm -rf {} \;
   '';
 
   passthru.updateScript = nix-update-script { };
