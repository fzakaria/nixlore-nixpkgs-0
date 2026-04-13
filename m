From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libhandy: enable strictDeps
Date: Mon, 13 Apr 2026 12:16:36 +0000
Message-ID: <509549.patch.95dfeb4d974a@nixpkgs.nixlore.dev>
In-Reply-To: <509549@nixpkgs.nixlore.dev>
References: <509549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509549/commits/95dfeb4d974add75751b5df4dd6bc69e596ea66f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libhandy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/li/libhandy/package.nix b/pkgs/by-name/li/libhandy/package.nix
index 94800313273f..2df28beb12d1 100644
--- a/pkgs/by-name/li/libhandy/package.nix
+++ b/pkgs/by-name/li/libhandy/package.nix
@@ -68,6 +68,10 @@ stdenv.mkDerivation (finalAttrs: {
     glade
   ];
 
+  checkInputs = [
+    librsvg
+  ];
+
   nativeCheckInputs = [
     xvfb-run
     at-spi2-atk
@@ -76,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     hicolor-icon-theme
   ];
 
+  strictDeps = true;
+
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Dglade_catalog=${if enableGlade then "enabled" else "disabled"}"
