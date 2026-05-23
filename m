From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-graphs: 1.8.8 -> 2.0.7
Date: Sat, 23 May 2026 12:28:46 +0000
Message-ID: <523341.patch.f0bc8711ede4@nixpkgs.nixlore.dev>
In-Reply-To: <523341@nixpkgs.nixlore.dev>
References: <523341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523341/commits/f0bc8711ede4c98216ae242c62e26aaf438139f0
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.gnome.org/World/Graphs/-/releases/v2.0.7

diff: https://gitlab.gnome.org/World/Graphs/-/compare/v1.8.8...v2.0.7
---
 pkgs/by-name/gn/gnome-graphs/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-graphs/package.nix b/pkgs/by-name/gn/gnome-graphs/package.nix
index 2f9cce6be336..7c67d0065544 100644
--- a/pkgs/by-name/gn/gnome-graphs/package.nix
+++ b/pkgs/by-name/gn/gnome-graphs/package.nix
@@ -14,12 +14,13 @@
   shared-mime-info,
   libadwaita,
   libgee,
+  sqlite,
   nix-update-script,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gnome-graphs";
-  version = "1.8.8";
+  version = "2.0.7";
   pyproject = false;
 
   src = fetchFromGitLab {
@@ -27,7 +28,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "World";
     repo = "Graphs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-XsdrXdIZmAngS52KmjcNbOWwYJsnhNGELSd0p3h/XWE=";
+    hash = "sha256-dyD/Kgzi1bBroKq0ksYWF5YRVHMYa3HO0GWA69rz5iU=";
   };
 
   nativeBuildInputs = [
@@ -46,10 +47,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     libadwaita
     libgee
+    sqlite
   ];
 
   dependencies = with python3Packages; [
     pygobject3
+    gio-pyio
     numpy
     numexpr
     sympy
