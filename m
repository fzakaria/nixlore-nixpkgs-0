From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karere: 2.5.5 -> 3.1.1
Date: Mon, 25 May 2026 01:09:36 +0000
Message-ID: <523828.patch.3e28a257572d@nixpkgs.nixlore.dev>
In-Reply-To: <523828@nixpkgs.nixlore.dev>
References: <523828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523828/commits/3e28a257572d940d84df173026ebf4780c909645
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tobagin/karere/compare/v2.5.5...v3.1.1

Changelog: https://github.com/tobagin/karere/blob/refs/tags/v3.1.1/CHANGELOG.md
---
 pkgs/by-name/ka/karere/package.nix | 39 +++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index 2ab08b90c989..b878da24fc4d 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -2,57 +2,72 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rustPlatform,
+  cargo,
   meson,
   ninja,
   pkg-config,
-  cargo,
+  rustPlatform,
   rustc,
   wrapGAppsHook4,
   blueprint-compiler,
   desktop-file-utils,
-  appstream,
-  gtk4,
   libadwaita,
   webkitgtk_6_0,
   glib-networking,
+  gst_all_1,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karere";
-  version = "2.5.5";
+  version = "3.1.1";
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "tobagin";
     repo = "karere";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cR4+nZvz7ELy9/POX9yZiryVcCcpC63mFhZ6kvR33i8=";
+    hash = "sha256-VJGTpkMkYKvU/I/DoyBMD9deciLzmrs48If1wQutvnE=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-h51B8iGiMWHbHogJSAKdm27QDBPzlrkCxlYOj9T4SuI=";
+    hash = "sha256-48ai2Jf/Uo+sXsT78v4usVEAn1zV/YVz4FZZs2ZZDa8=";
   };
 
   nativeBuildInputs = [
+    cargo
     meson
     ninja
     pkg-config
-    cargo
-    rustc
     rustPlatform.cargoSetupHook
+    rustc
     wrapGAppsHook4
     blueprint-compiler
     desktop-file-utils
-    appstream
   ];
 
   buildInputs = [
-    gtk4
     libadwaita
     webkitgtk_6_0
     glib-networking
-  ];
+  ]
+  ++ (with gst_all_1; [
+    gstreamer
+    gst-plugins-base
+    gst-plugins-good
+    gst-plugins-bad
+    gst-libav
+  ]);
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set FLATPAK_ID io.github.tobagin.karere
+    )
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Gtk4 Whatsapp client";
