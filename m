From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tikz-editor: 0.6.0 -> 1.0.0
Date: Fri, 23 Oct 2026 12:06:37 +0000
Message-ID: <577823.patch.f7ea63db3420@nixpkgs.nixlore.dev>
In-Reply-To: <577823@nixpkgs.nixlore.dev>
References: <577823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577823/commits/f7ea63db34205ffd82811e422562df8549cb8eb3
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Sonnet 5.5
---
 pkgs/by-name/ti/tikz-editor/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ti/tikz-editor/package.nix b/pkgs/by-name/ti/tikz-editor/package.nix
index d43b48f7d047..e02f80ccd543 100644
--- a/pkgs/by-name/ti/tikz-editor/package.nix
+++ b/pkgs/by-name/ti/tikz-editor/package.nix
@@ -11,11 +11,13 @@
   wrapGAppsHook4,
   webkitgtk_4_1,
   apple-sdk_15,
+  zenity,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tikz-editor";
-  version = "0.6.0";
+  version = "1.0.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -23,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "DominikPeters";
     repo = "tikz-editor";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-uhdATteczoelvZtyClVa48PINf5FUkAhTcQPADkhIeY=";
+    hash = "sha256-qr3+KZi12GWLTy89iw1i2WXC7GTfLPC2QTDSx64u6Bw=";
   };
 
   cargoRoot = "apps/desktop/src-tauri";
-  cargoHash = "sha256-tIhjljsgDkVHvUKpPAjZUQvmEWNopE/NXjbcIt9LBv4=";
+  cargoHash = "sha256-AHw082R5Ow2FpPujJStDQKIjxEkn8SLp3ZL9wxX7vQE=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-dUrnaZ5nVJTHbA5mkigAsa7xhuAnOV8gO3GqqJFQBJQ=";
+    hash = "sha256-440dfBtZE6KOfDIf6SIdMCyY30OFTQG6AYN3XFjZ8rU=";
   };
 
   preBuild = ''
@@ -59,6 +61,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
       apple-sdk_15
     ];
 
+  # tikz-editor shells out to zenity for message dialogs (e.g. the unsaved changes prompt)
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ zenity ]})
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "WYSIWYG editor for TikZ diagrams in LaTeX";
     homepage = "https://tikz.dev/editor/";
