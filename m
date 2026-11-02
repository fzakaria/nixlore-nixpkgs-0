From: "Bart Brouns" <bart@magnetophon.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhhyou-plugins-juce: 0.1.0 -> 0.2.0
Date: Mon, 02 Nov 2026 00:00:15 +0000
Message-ID: <582015.patch.451d7937b460@nixpkgs.nixlore.dev>
In-Reply-To: <582015@nixpkgs.nixlore.dev>
References: <582015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582015/commits/451d7937b460cc7d8595a927b3c012e4cf18bb70
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uh/uhhyou-plugins-juce/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
index e857beb564c3..93230b2a5cae 100644
--- a/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
+++ b/pkgs/by-name/uh/uhhyou-plugins-juce/package.nix
@@ -3,6 +3,7 @@
   cmake,
   curl,
   fetchFromGitHub,
+  fontconfig,
   freetype,
   lib,
   libGL,
@@ -16,12 +17,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "uhhyou-plugins-juce";
-  version = "0.1.0";
+  version = "0.2.0";
   src = fetchFromGitHub {
     owner = "ryukau";
     repo = "UhhyouPluginsJuce";
     tag = "UhhyouPluginsJuce${finalAttrs.version}";
-    hash = "sha256-oHxyOTiqEwdNUKGQNjjfdRkzMa+4TYX6Vf6ZS9BTcC0=";
+    hash = "sha256-arMXVzS2niKN3Wa2GTHuOHP3VoQ4ng/smBqkDsJ0R6I=";
     fetchSubmodules = true;
   };
   nativeBuildInputs = [
@@ -31,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     curl
+    fontconfig
     freetype
     libGL
     libxcursor
@@ -49,7 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/lib/vst3
-    cp -r *_artefacts/Release/VST3/*.vst3 $out/lib/vst3/
+    find . -type d -name '*.vst3' -exec cp -r {} $out/lib/vst3/ \;
+
     runHook postInstall
   '';
 
