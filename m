From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/24] fixed media kit error
Date: Tue, 25 Nov 2025 18:48:48 +0000
Message-ID: <465019.patch.21acf73d271f@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/21acf73d271f08abb3c23a6e6f880d6456b1cb64
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index e6086d7591d7..85c91928d86b 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -64,6 +64,26 @@ flutter335.buildFlutterApplication {
             --replace-fail 'find_package(ALSA REQUIRED)' 'pkg_check_modules(ALSA REQUIRED alsa)'
         '';
 
+        installPhase = ''
+          runHook preInstall
+
+          mkdir $out
+          cp -r ./* $out/
+
+          runHook postInstall
+        '';
+      };
+
+    media_kit_libs_linux =
+      { version, src, ... }:
+      stdenv.mkDerivation {
+        pname = "media_kit_libs_linux";
+        inherit version src;
+        inherit (src) passthru;
+
+        # No patching needed for media_kit_libs_linux
+        dontPatch = true;
+
         installPhase = ''
           runHook preInstall
 
