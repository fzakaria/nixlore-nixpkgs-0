From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon-library: 0.0.19 -> 0.0.22
Date: Sun, 15 Mar 2026 12:52:43 +0000
Message-ID: <500055.patch.ed34526e265e@nixpkgs.nixlore.dev>
In-Reply-To: <500055@nixpkgs.nixlore.dev>
References: <500055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500055/commits/ed34526e265e2f591371058a73c9370da725ee40
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/design/icon-library/-/compare/0.0.19...0.0.22
---
 pkgs/by-name/ic/icon-library/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ic/icon-library/package.nix b/pkgs/by-name/ic/icon-library/package.nix
index 923c7453c74d..425df1b3b40c 100644
--- a/pkgs/by-name/ic/icon-library/package.nix
+++ b/pkgs/by-name/ic/icon-library/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitLab,
   wrapGAppsHook4,
   buildPackages,
   cargo,
@@ -10,6 +10,7 @@
   ninja,
   pkg-config,
   rustc,
+  rustPlatform,
   gettext,
   gdk-pixbuf,
   glib,
@@ -20,11 +21,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "icon-library";
-  version = "0.0.19";
+  version = "0.0.22";
 
-  src = fetchurl {
-    url = "https://gitlab.gnome.org/World/design/icon-library/uploads/7725604ce39be278abe7c47288085919/icon-library-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nWGTYoSa0/fxnD0Mb2132LkeB1oa/gj/oIXBbI+FDw8=";
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    group = "World";
+    owner = "design";
+    repo = "icon-library";
+    tag = finalAttrs.version;
+    hash = "sha256-XpvD7AYFx3GRcYqdDBrMo7vQIUYaE3zxtsoSgLNDDzU=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-OkVUAQnui0PzYXjoC6nTcLNqD/TLkz5pVtjV+7KSUq4=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
@@ -42,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     ninja
     pkg-config
     rustc
+    rustPlatform.cargoSetupHook
     wrapGAppsHook4
   ];
   buildInputs = [
