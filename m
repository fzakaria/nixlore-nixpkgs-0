From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pdftag: 1.0.5 -> 2.0.0
Date: Mon, 16 Nov 2026 20:36:44 +0000
Message-ID: <589163.patch.2f9bf20f86c9@nixpkgs.nixlore.dev>
In-Reply-To: <589163@nixpkgs.nixlore.dev>
References: <589163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589163/commits/2f9bf20f86c91a876a8bdcf091e23d2cdee320ea
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/arrufat/pdftag/releases/tag/2.0.0
---
 pkgs/by-name/pd/pdftag/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pd/pdftag/package.nix b/pkgs/by-name/pd/pdftag/package.nix
index 738ab6684c41..53f1cc8a3d9c 100644
--- a/pkgs/by-name/pd/pdftag/package.nix
+++ b/pkgs/by-name/pd/pdftag/package.nix
@@ -6,36 +6,39 @@
   meson,
   vala,
   ninja,
-  gtk3,
+  gtk4,
+  libadwaita,
   poppler,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdftag";
-  version = "1.0.5";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "arrufat";
     repo = "pdftag";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1paj8hs27akzsivn01a30fl3zx5gfn1h89wxg2m72fd806hk0hql";
+    tag = finalAttrs.version;
+    hash = "sha256-vUQ6k0pHhrlrO54x9Yx7we3wbX9NlVY2rIPW30ippj4=";
   };
 
   nativeBuildInputs = [
     pkg-config
     meson
     ninja
-    wrapGAppsHook3
+    wrapGAppsHook4
     vala
   ];
   buildInputs = [
-    gtk3
+    gtk4
+    libadwaita
     poppler
   ];
 
   meta = {
     description = "Edit metadata found in PDFs";
+    changelog = "https://github.com/arrufat/pdftag/releases/tag/${finalAttrs.version}";
     homepage = "https://github.com/arrufat/pdftag";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
