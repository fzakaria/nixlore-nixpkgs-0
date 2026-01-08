From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] karere: 1.1.0 -> 2.0.9
Date: Thu, 08 Jan 2026 14:43:45 +0000
Message-ID: <478088.patch.86215e47846c@nixpkgs.nixlore.dev>
In-Reply-To: <478088@nixpkgs.nixlore.dev>
References: <478088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478088/commits/86215e47846ca9050710a83b9d292da947071c57
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karere/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
index 8fbcf36a4e29..1461ec740954 100644
--- a/pkgs/by-name/ka/karere/package.nix
+++ b/pkgs/by-name/ka/karere/package.nix
@@ -2,10 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  vala,
+  rustPlatform,
   meson,
   ninja,
   pkg-config,
+  cargo,
+  rustc,
   wrapGAppsHook4,
   blueprint-compiler,
   desktop-file-utils,
@@ -13,26 +15,32 @@
   gtk4,
   libadwaita,
   webkitgtk_6_0,
-  json-glib,
-  libgee,
+  glib-networking,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "karere";
-  version = "1.1.0";
+  version = "2.0.9";
 
   src = fetchFromGitHub {
     owner = "tobagin";
     repo = "karere";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-4jV2vE7KtdpA9qjKR4xj/w6g1WZD/l8ezRtuFyzJtZ8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-roxynxGiM43VHl+ngo/EMKEJ56XaYA6qaok/SzppFlY=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-BYG1TgCbkaQlquFy/tmjzdfypc8yno7w7SdBsgqOxkU=";
   };
 
   nativeBuildInputs = [
-    vala
     meson
     ninja
     pkg-config
+    cargo
+    rustc
+    rustPlatform.cargoSetupHook
     wrapGAppsHook4
     blueprint-compiler
     desktop-file-utils
@@ -43,8 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libadwaita
     webkitgtk_6_0
-    json-glib
-    libgee
+    glib-networking
   ];
 
   meta = {
