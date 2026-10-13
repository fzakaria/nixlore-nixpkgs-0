From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inotify-tools: 4.25.9.0 -> 4.26.270
Date: Tue, 13 Oct 2026 20:26:56 +0000
Message-ID: <573758.patch.f7fd92f68d63@nixpkgs.nixlore.dev>
In-Reply-To: <573758@nixpkgs.nixlore.dev>
References: <573758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573758/commits/f7fd92f68d63240814e010b155defeee7708b6d9
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/inotify-tools/inotify-tools/releases/tag/4.26.270

Co-authored-by: Peder Bergebakken Sundt <pbsds@hotmail.com>
---
 pkgs/by-name/in/inotify-tools/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 2a574a789d8e..35b3e3f2ee52 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -1,28 +1,22 @@
 {
   lib,
-  stdenv,
-  autoreconfHook,
+  rustPlatform,
   fetchFromGitHub,
   nix-update-script,
-  fanotifySupport ? true,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inotify-tools";
-  version = "4.25.9.0";
+  version = "4.26.270";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    hash = "sha256-u7bnFmSEXNGVZTJ71kOTscQLymbjJblJCIY9Uj7/3mM=";
+    hash = "sha256-89EMtoJgfL7mzTXs5G5u5dZ4wrFK3MyIQaI9gI8eUgU=";
   };
 
-  configureFlags = [
-    (lib.enableFeature fanotifySupport "fanotify")
-  ];
-
-  nativeBuildInputs = [ autoreconfHook ];
+  cargoHash = "sha256-KPbnEx2QmHBHMpwrT6MJkjfKldWqEEfiLDiHlbiGMD4=";
 
   passthru = {
     updateScript = nix-update-script { };
