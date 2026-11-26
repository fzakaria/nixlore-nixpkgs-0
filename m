From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.django-filer: 3.4.4 -> 3.6.0
Date: Thu, 26 Nov 2026 12:19:58 +0000
Message-ID: <593593.patch.3f0d4af5dbf6@nixpkgs.nixlore.dev>
In-Reply-To: <593593@nixpkgs.nixlore.dev>
References: <593593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593593/commits/3f0d4af5dbf600930b7f9b962058d87011830c95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the new py-svg-hush dependency and restrict automated updates to stable tags.

(cherry picked from commit 91161757bc5003f6ae83db1f822869b272505542)
---
 .../python-modules/django-filer/default.nix   | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/django-filer/default.nix b/pkgs/development/python-modules/django-filer/default.nix
index 2e7314057fb9..603ed752f602 100644
--- a/pkgs/development/python-modules/django-filer/default.nix
+++ b/pkgs/development/python-modules/django-filer/default.nix
@@ -9,35 +9,36 @@
   python,
   easy-thumbnails,
   pillow-heif,
+  py-svg-hush,
   django-app-helper,
   distutils,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "django-filer";
-  version = "3.4.4";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django-cms";
     repo = "django-filer";
     tag = version;
-    hash = "sha256-HB82YDS6RV4wg10XUxGpfRzebIbI5QMvyzYq01AWWj0=";
+    hash = "sha256-Mi4LqW6kSL1H4FBgkCbTxyNM61LnY/gw4kiqGus8BLs=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [ "svglib" ];
-
   dependencies = [
     django
     django-polymorphic
     easy-thumbnails
-  ]
-  ++ easy-thumbnails.optional-dependencies.svg;
+    py-svg-hush
+  ];
 
   optional-dependencies = {
     heif = [ pillow-heif ];
+    svg = easy-thumbnails.optional-dependencies.svg;
   };
 
   checkInputs = [
@@ -51,13 +52,14 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=^([0-9]+\\.[0-9]+\\.[0-9]+)$" ];
+  };
+
   meta = {
     changelog = "https://github.com/django-cms/django-filer/blob/${src.tag}/CHANGELOG.rst";
     description = "File management application for Django";
     homepage = "https://github.com/django-cms/django-filer";
-    knownVulnerabilities = [
-      "CVE-2026-69131"
-    ];
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.onny ];
   };
