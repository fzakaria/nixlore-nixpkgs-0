From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/83] papers: add update script
Date: Wed, 05 Nov 2025 13:12:34 +0000
Message-ID: <458816.patch.02e6ce9d7e96@nixpkgs.nixlore.dev>
In-Reply-To: <458816@nixpkgs.nixlore.dev>
References: <458816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458816/commits/02e6ce9d7e964fba551613dd2653cf8720439ea0
X-GitHub-Login: GwendalBeaumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papers/package.nix | 33 ++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index c3dbc70c1983..399cef8184f0 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -33,6 +33,9 @@
   exempi,
   cargo,
   rustPlatform,
+  _experimental-update-script-combinators,
+  common-updater-scripts,
+  gnome,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -133,6 +136,36 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput "share/doc" "$devdoc"
   '';
 
+  passthru = {
+    updateScript =
+      let
+        updateSource = gnome.updateScript {
+          packageName = "papers";
+        };
+
+        updateLockfile = {
+          command = [
+            "sh"
+            "-c"
+            ''
+              PATH=${
+                lib.makeBinPath [
+                  common-updater-scripts
+                ]
+              }
+              update-source-version papers --ignore-same-version --source-key=cargoDeps.vendorStaging > /dev/null
+            ''
+          ];
+          # Experimental feature: do not copy!
+          supportedFeatures = [ "silent" ];
+        };
+      in
+      _experimental-update-script-combinators.sequence [
+        updateSource
+        updateLockfile
+      ];
+  };
+
   meta = with lib; {
     homepage = "https://gitlab.gnome.org/GNOME/papers";
     changelog = "https://gitlab.gnome.org/GNOME/papers/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
