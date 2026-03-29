From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] exercise-timer: 1.8.5 -> 1.9.1
Date: Sun, 29 Mar 2026 10:56:40 +0000
Message-ID: <504662.patch.4bd152a80435@nixpkgs.nixlore.dev>
In-Reply-To: <504662@nixpkgs.nixlore.dev>
References: <504662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504662/commits/4bd152a80435fc2145f5b46ca2622155b91d6e37
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9623891402dbf9c609d814edf9bd6cc2c4078908)
---
 pkgs/by-name/ex/exercise-timer/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ex/exercise-timer/package.nix b/pkgs/by-name/ex/exercise-timer/package.nix
index b5156a0b2c68..d7068ec8d015 100644
--- a/pkgs/by-name/ex/exercise-timer/package.nix
+++ b/pkgs/by-name/ex/exercise-timer/package.nix
@@ -3,9 +3,11 @@
   stdenv,
   alsa-lib,
   appstream-glib,
+  blueprint-compiler,
   cargo,
   desktop-file-utils,
   fetchFromGitHub,
+  json-glib,
   glib,
   gtk4,
   libadwaita,
@@ -16,27 +18,24 @@
   rustPlatform,
   rustc,
   wrapGAppsHook4,
+  vala,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "exercise-timer";
-  version = "1.8.5";
+  version = "1.9.1";
 
   src = fetchFromGitHub {
     owner = "mfep";
     repo = "exercise-timer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yparZ9XmHkjwvgpnERpi8hvRXdb8R+kAyFOFl+exXb4=";
+    hash = "sha256-81bGX5Oa5z5AbtYDzPcSyFsz0/zWcDw/Ky9n+EfnZNo=";
     fetchLFS = true;
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-JObzeiQHEGIDjOung3o8dpaXVcOoJS2v1hyrcS1fqcI=";
-  };
-
   nativeBuildInputs = [
     appstream-glib
+    blueprint-compiler
     cargo
     desktop-file-utils
     glib
@@ -44,13 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    rustPlatform.cargoSetupHook
     rustc
     wrapGAppsHook4
+    vala
   ];
 
   buildInputs = [
     alsa-lib
+    json-glib
     libadwaita
   ];
 
