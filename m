From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/39] pied: modernize
Date: Sun, 13 Sep 2026 16:10:52 +0000
Message-ID: <562933.patch.2416979a4279@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/2416979a4279c6ed2a31768339b5da09b4501c18
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pied/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pi/pied/package.nix b/pkgs/by-name/pi/pied/package.nix
index ef1fbe58531b..7fc09d8d45f7 100644
--- a/pkgs/by-name/pi/pied/package.nix
+++ b/pkgs/by-name/pi/pied/package.nix
@@ -5,22 +5,20 @@
   gst_all_1,
 }:
 
-flutter347.buildFlutterApplication rec {
+flutter347.buildFlutterApplication (finalAttrs: {
   pname = "pied";
   version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "Elleo";
     repo = "pied";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-5QnlbhsOmQx8DiKdTLQe0DAmKedHgUWZkEEWuls0Kz4=";
   };
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
   patches = [ ./patches/add_piper_tts-path.patch ];
 
-  strictDeps = true;
-
   buildInputs = [
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
@@ -35,7 +33,7 @@ flutter347.buildFlutterApplication rec {
   meta = {
     description = "Piper text-to-speech voice manager for use with Speech Dispatcher";
     homepage = "https://github.com/Elleo/pied";
-    changelog = "https://github.com/Elleo/pied/releases/tag/${src.tag}";
+    changelog = "https://github.com/Elleo/pied/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ genga898 ];
     mainProgram = "pied";
@@ -44,4 +42,4 @@ flutter347.buildFlutterApplication rec {
       lib.systems.inspect.patterns.isDarwin
     ];
   };
-}
+})
