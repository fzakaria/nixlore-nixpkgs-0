From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] openttd: add passthru.updateScript
Date: Tue, 17 Nov 2026 08:36:35 +0000
Message-ID: <589395.patch.a758e32e185d@nixpkgs.nixlore.dev>
In-Reply-To: <589395@nixpkgs.nixlore.dev>
References: <589395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589395/commits/a758e32e185d899a5a2904f5d08248a4079c61f3
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd/package.nix | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/pkgs/by-name/op/openttd/package.nix b/pkgs/by-name/op/openttd/package.nix
index 076baa517c6d..0ed14dc590c1 100644
--- a/pkgs/by-name/op/openttd/package.nix
+++ b/pkgs/by-name/op/openttd/package.nix
@@ -39,6 +39,8 @@
   makeWrapper,
   buildPackages,
   versionCheckHook,
+  nix-update-script,
+  _experimental-update-script-combinators,
 }:
 
 let
@@ -142,6 +144,22 @@ stdenv.mkDerivation (finalAttrs: {
       cp -r ${openttd-openmsx}/* $out/share/games/openttd/baseset
     '';
 
+  passthru.updateScript = _experimental-update-script-combinators.sequence (
+    map
+      (
+        pkg:
+        (nix-update-script {
+          attrPath = pkg;
+        })
+      )
+      [
+        "openttd-opengfx"
+        "openttd-opensfx"
+        "openttd-openmsx"
+        "openttd"
+      ]
+  );
+
   meta = {
     description = ''Open source clone of the Microprose game "Transport Tycoon Deluxe"'';
     mainProgram = "openttd";
