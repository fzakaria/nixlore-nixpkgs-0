From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drum-machine: 1.5.0 -> 2.2.0
Date: Sat, 07 Mar 2026 04:09:14 +0000
Message-ID: <497440.patch.9b937dc9044e@nixpkgs.nixlore.dev>
In-Reply-To: <497440@nixpkgs.nixlore.dev>
References: <497440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497440/commits/9b937dc9044e72e781c69dcd123283774b7a6081
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drum-machine/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dr/drum-machine/package.nix b/pkgs/by-name/dr/drum-machine/package.nix
index ba6d620b669c..ef0051b9264e 100644
--- a/pkgs/by-name/dr/drum-machine/package.nix
+++ b/pkgs/by-name/dr/drum-machine/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   appstream,
+  blueprint-compiler,
   desktop-file-utils,
   fetchFromGitHub,
   glib,
@@ -18,20 +19,21 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "drum-machine";
-  version = "1.5.0";
-  pyproject = false;
+  version = "2.2.0";
+  pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "Revisto";
     repo = "drum-machine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F3h3BxLNkJq0jpfNOGcTbckpc8CksyA3Bc8GNKviB+I=";
+    hash = "sha256-CBDRoUD4kvbqkyUzxmPEcbW4UJLycRAYC4s40fZ0xYY=";
   };
 
   strictDeps = true;
 
   nativeBuildInputs = [
     appstream
+    blueprint-compiler
     desktop-file-utils
     glib
     gobject-introspection
