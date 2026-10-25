From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svtplay-dl: 4.199 -> 4.211
Date: Sun, 25 Oct 2026 08:18:42 +0000
Message-ID: <578660.patch.31418fa92cde@nixpkgs.nixlore.dev>
In-Reply-To: <578660@nixpkgs.nixlore.dev>
References: <578660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578660/commits/31418fa92cde113aa868e84ae55c443f1e4806ea
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also start using version check hook.
---
 pkgs/by-name/sv/svtplay-dl/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sv/svtplay-dl/package.nix b/pkgs/by-name/sv/svtplay-dl/package.nix
index 8aa29940ec19..8f4e5bd5222a 100644
--- a/pkgs/by-name/sv/svtplay-dl/package.nix
+++ b/pkgs/by-name/sv/svtplay-dl/package.nix
@@ -6,6 +6,7 @@
   python3Packages,
   perl,
   ffmpeg,
+  versionCheckHook,
 }:
 
 let
@@ -22,7 +23,7 @@ let
     requests-mock
     ;
 
-  version = "4.199";
+  version = "4.211";
 
 in
 
@@ -35,7 +36,7 @@ buildPythonApplication {
     owner = "spaam";
     repo = "svtplay-dl";
     tag = version;
-    hash = "sha256-anPYRC/BDJnLtuVBaGHmU4K6e4xw/ZvDeUMXes508Kg=";
+    hash = "sha256-6doZQN4hXlK/TLSY0VekGwNrZ9WVFOrEYxjxbnariXc=";
   };
 
   build-system = [ setuptools ];
@@ -54,11 +55,13 @@ buildPythonApplication {
   ];
 
   nativeCheckInputs = [
-    pytestCheckHook
     mock
+    pytestCheckHook
     requests-mock
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   pytestFlags = [
     "--doctest-modules"
   ];
@@ -76,10 +79,6 @@ buildPythonApplication {
     makeWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ ffmpeg ]}")
   '';
 
-  postInstallCheck = ''
-    $out/bin/svtplay-dl --help > /dev/null
-  '';
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
