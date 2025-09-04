From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fvm: add updateScript
Date: Thu, 04 Sep 2025 09:42:19 +0000
Message-ID: <440103.patch.cea2daf73690@nixpkgs.nixlore.dev>
In-Reply-To: <440103@nixpkgs.nixlore.dev>
References: <440103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440103/commits/cea2daf73690778b30c1b8ef709b64a5450cba61
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvm/package.nix | 28 ++++++++++++++++++++++++----
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index 79b9adae63df..2006c32cce08 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -2,11 +2,13 @@
   lib,
   buildDartApplication,
   fetchFromGitHub,
-  nix-update-script,
+  runCommand,
+  yq-go,
+  _experimental-update-script-combinators,
+  gitUpdater,
 }:
 
-buildDartApplication rec {
-  pname = "fvm";
+let
   version = "3.2.1";
 
   src = fetchFromGitHub {
@@ -15,10 +17,28 @@ buildDartApplication rec {
     tag = version;
     hash = "sha256-i7sJRBrS5qyW8uGlx+zg+wDxsxgmolTMcikHyOzv3Bs=";
   };
+in
+buildDartApplication {
+  pname = "fvm";
+  inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    pubspecSource =
+      runCommand "pubspec.lock.json"
+        {
+          inherit src;
+          nativeBuildInputs = [ yq-go ];
+        }
+        ''
+          yq eval --output-format=json --prettyPrint $src/pubspec.lock > "$out"
+        '';
+    updateScript = _experimental-update-script-combinators.sequence [
+      (gitUpdater { })
+      (_experimental-update-script-combinators.copyAttrOutputToFile "fvm.pubspecSource" ./pubspec.lock.json)
+    ];
+  };
 
   meta = {
     description = "Simple CLI to manage Flutter SDK versions";
