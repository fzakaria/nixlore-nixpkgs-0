From: "Ignacio Perez" <ignacio@feuer.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cartero: 0.2.2 -> 0.2.4
Date: Fri, 15 Aug 2025 20:54:31 +0000
Message-ID: <434071.patch.049c1e483f06@nixpkgs.nixlore.dev>
In-Reply-To: <434071@nixpkgs.nixlore.dev>
References: <434071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434071/commits/049c1e483f06aa7654a0ebda066d37646b23020d
X-GitHub-Login: 0xErwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cartero/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ca/cartero/package.nix b/pkgs/by-name/ca/cartero/package.nix
index 06dd4c480f87..b68e30b59edb 100644
--- a/pkgs/by-name/ca/cartero/package.nix
+++ b/pkgs/by-name/ca/cartero/package.nix
@@ -15,21 +15,27 @@
   libadwaita,
   gtksourceview5,
   openssl,
+  python313,
+  gtk4,
+  shared-mime-info,
+  glib,
+  hicolor-icon-theme,
+  pango,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "cartero";
-  version = "0.2.2";
+  version = "0.2.4";
 
   src = fetchFromGitHub {
     owner = "danirod";
     repo = "cartero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WQ1pGAIFOwXZ+cokHTBPkFrTGikqpEYxK7J5LFqoeH0=";
+    hash = "sha256-l6UYsidMqTsEiabviWGAsEOFyDslpP2wIws0Yk10se4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-vmpBZqRo3Wc7E1d/UzZWDfV96cI9WaSykdxEOTN9KvU=";
+    hash = "sha256-HUwIbrWt9coPjUKRL1nnt0NurwkEGV/Z07BHySnVfQo=";
   };
 
   nativeBuildInputs = [
@@ -42,15 +48,26 @@ stdenv.mkDerivation (finalAttrs: {
     blueprint-compiler
     wrapGAppsHook4
     desktop-file-utils
-    libxml2 # xmllint
+    libxml2
+    python313
+    gtk4
+    shared-mime-info
+    glib
+    hicolor-icon-theme
   ];
 
   buildInputs = [
     libadwaita
     gtksourceview5
     openssl
+    pango
+    libadwaita
   ];
 
+  postPatch = ''
+    patchShebangs --build build-aux/gen-version.py
+  '';
+
   meta = {
     description = "Make HTTP requests and test APIs";
     longDescription = ''
