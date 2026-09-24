From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordvpn: regenerate gui pubspec.lock.json in updateScript
Date: Thu, 24 Sep 2026 04:46:20 +0000
Message-ID: <566391.patch.c7eaa9cd560f@nixpkgs.nixlore.dev>
In-Reply-To: <566391@nixpkgs.nixlore.dev>
References: <566391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566391/commits/c7eaa9cd560fe0d9620c558c8cfb297678847628
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update-script only bumps version/hash; it has no knowledge of
Flutter's pubspec.lock.json, so the GUI subpackage would keep going
stale on every automated update run. Add a pubspecSource derivation
to gui.nix (same pattern as kazumi/butterfly) and chain it after
nix-update via _experimental-update-script-combinators.sequence so
r-ryantm-triggered updates regenerate it too.

Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 pkgs/by-name/no/nordvpn/gui.nix     | 12 ++++++++++++
 pkgs/by-name/no/nordvpn/package.nix | 25 +++++++++++++++++--------
 2 files changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/no/nordvpn/gui.nix b/pkgs/by-name/no/nordvpn/gui.nix
index 780597ebb79f..52f5bd9fae0f 100644
--- a/pkgs/by-name/no/nordvpn/gui.nix
+++ b/pkgs/by-name/no/nordvpn/gui.nix
@@ -9,6 +9,8 @@
   lib,
   makeDesktopItem,
   libx11,
+  runCommand,
+  yq-go,
 }:
 flutter.buildFlutterApplication {
   pname = "nordvpn-gui";
@@ -41,6 +43,16 @@ flutter.buildFlutterApplication {
     ))
   ];
 
+  passthru.pubspecSource =
+    runCommand "pubspec.lock.json"
+      {
+        inherit src;
+        nativeBuildInputs = [ yq-go ];
+      }
+      ''
+        yq eval --output-format=json --prettyPrint $src/gui/pubspec.lock > "$out"
+      '';
+
   meta = meta // {
     description = "NordVPN graphical interface";
     mainProgram = "nordvpn-gui";
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 1a20d30efb59..bdf40c266c33 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -4,6 +4,7 @@
   lib,
   nix-update-script,
   symlinkJoin,
+  _experimental-update-script-combinators,
 }:
 let
   version = "5.4.0";
@@ -53,14 +54,22 @@ symlinkJoin {
   passthru = {
     cli = callPackage ./cli.nix common;
     gui = callPackage ./gui.nix common;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--subpackage"
-        "cli"
-        "--subpackage"
-        "gui"
-      ];
-    };
+    updateScript = _experimental-update-script-combinators.sequence [
+      (nix-update-script {
+        extraArgs = [
+          "--subpackage"
+          "cli"
+          "--subpackage"
+          "gui"
+        ];
+      })
+      (
+        (_experimental-update-script-combinators.copyAttrOutputToFile "nordvpn.gui.pubspecSource" ./pubspec.lock.json)
+        // {
+          supportedFeatures = [ ];
+        }
+      )
+    ];
   };
 
   meta = common.meta // {
