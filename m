From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] hushboard: modernize
Date: Sat, 27 Sep 2025 10:02:28 +0000
Message-ID: <446600.patch.9bf2277b90a8@nixpkgs.nixlore.dev>
In-Reply-To: <446600@nixpkgs.nixlore.dev>
References: <446600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446600/commits/9bf2277b90a89df5bb857d951fd102f402bbfb13
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/hushboard/default.nix | 22 ++++++++++++++-----
 1 file changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
index b354be1ac63c..fe925dbaef0e 100644
--- a/pkgs/applications/audio/hushboard/default.nix
+++ b/pkgs/applications/audio/hushboard/default.nix
@@ -12,12 +12,14 @@
   six,
   wrapGAppsHook3,
   xlib,
+  nix-update-script,
+  setuptools,
 }:
 
 buildPythonApplication {
   pname = "hushboard";
   version = "unstable-2021-03-17";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stuartlangridge";
@@ -26,6 +28,8 @@ buildPythonApplication {
     sha256 = "06jav6j0bsxhawrq31cnls8zpf80fpwk0cak5s82js6wl4vw2582";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [
     wrapGAppsHook3
     gobject-introspection
@@ -62,15 +66,21 @@ buildPythonApplication {
     cp hushboard-512.png $out/share/icons/hicolor/512x512/apps/hushboard.png
   '';
 
-  # There are no tests
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  # no tests
   doCheck = false;
 
-  meta = with lib; {
+  pythonImportsCheck = [
+    "hushboard"
+  ];
+
+  meta = {
     homepage = "https://kryogenix.org/code/hushboard/";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     description = "Mute your microphone while typing";
     mainProgram = "hushboard";
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ keysmashes ];
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ keysmashes ];
   };
 }
