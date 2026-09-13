From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/39] kelivo: make extraWrapProgramArgs a list, clean up
Date: Sun, 13 Sep 2026 16:10:38 +0000
Message-ID: <562933.patch.04be4edc6c7e@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/04be4edc6c7e258cfc3e42db69aae4eb9c5c5359
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/kelivo/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ke/kelivo/package.nix b/pkgs/by-name/ke/kelivo/package.nix
index d8c542f5c664..2b42729aa06a 100644
--- a/pkgs/by-name/ke/kelivo/package.nix
+++ b/pkgs/by-name/ke/kelivo/package.nix
@@ -15,9 +15,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
   pname = "kelivo";
   version = "1.3.4";
 
-  strictDeps = true;
-  __structuredAttrs = true;
-
   src = fetchFromGitHub {
     owner = "Chevey339";
     repo = "kelivo";
@@ -27,9 +24,6 @@ flutter344.buildFlutterApplication (finalAttrs: {
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  # Under `__structuredAttrs = true`, passAsFile leaves pubspecLockFilePath empty.
-  env.pubspecLockFilePath = "./pubspec.lock.json";
-
   nativeBuildInputs = [ copyDesktopItems ];
 
   buildInputs = [
@@ -41,9 +35,12 @@ flutter344.buildFlutterApplication (finalAttrs: {
     libayatana-appindicator
   ];
 
-  extraWrapProgramArgs = ''
-    --prefix LD_LIBRARY_PATH : $out/app/kelivo/lib
-  '';
+  extraWrapProgramArgs = [
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    "$out/app/kelivo/lib"
+  ];
 
   postInstall = ''
     install -Dm644 assets/app_icon.png $out/share/icons/hicolor/1024x1024/apps/kelivo.png
