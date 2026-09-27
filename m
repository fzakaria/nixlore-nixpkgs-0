From: "Zebreus" <zebreus@zebre.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photini: 2024.9.1 -> 2026.8.0
Date: Sun, 27 Sep 2026 12:50:03 +0000
Message-ID: <567480.patch.167d44ef18f0@nixpkgs.nixlore.dev>
In-Reply-To: <567480@nixpkgs.nixlore.dev>
References: <567480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567480/commits/167d44ef18f0918a0521cbd8bbfed69156593e60
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also fix meta.changelog, which pointed to a 404 readthedocs page.

Assisted-by: claude-code with claude opus 5.5
---
 pkgs/by-name/ph/photini/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ph/photini/package.nix b/pkgs/by-name/ph/photini/package.nix
index 9b63d78157d3..64218e88a151 100644
--- a/pkgs/by-name/ph/photini/package.nix
+++ b/pkgs/by-name/ph/photini/package.nix
@@ -7,21 +7,21 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "photini";
-  version = "2024.9.1";
+  version = "2026.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jim-easterbrook";
     repo = "Photini";
     tag = finalAttrs.version;
-    hash = "sha256-0jr1mNejCF0yW9LkrrsOTcE4ZPGZrMU9Pnt0eXD+3YQ=";
+    hash = "sha256-IztPABT/CVTyWS0bIrypJ05Gk2UlXr3HN7nLCNpejmE=";
   };
 
   build-system = with python3Packages; [ setuptools-scm ];
   dependencies = with python3Packages; [
     pyside6
     cachetools
-    appdirs
+    platformdirs
     chardet
     exiv2
     filetype
@@ -39,7 +39,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/jim-easterbrook/Photini";
-    changelog = "https://photini.readthedocs.io/en/release-${finalAttrs.version}/misc/changelog.html";
+    changelog = "https://github.com/jim-easterbrook/Photini/blob/${finalAttrs.src.tag}/CHANGELOG.txt";
     description = "Easy to use digital photograph metadata (Exif, IPTC, XMP) editing application";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ zebreus ];
