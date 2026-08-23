From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.django-types: 0.22.0 -> 0.24.0
Date: Sun, 23 Aug 2026 23:52:03 +0000
Message-ID: <555900.patch.418eb2c39db9@nixpkgs.nixlore.dev>
In-Reply-To: <555900@nixpkgs.nixlore.dev>
References: <555900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555900/commits/418eb2c39db9d037bddc3398aa6b176b4be14051
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sbdchd/django-types/blob/main/CHANGELOG.md
---
 .../python-modules/django-types/default.nix        | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/django-types/default.nix b/pkgs/development/python-modules/django-types/default.nix
index 326a0bb2a860..42b69b064729 100644
--- a/pkgs/development/python-modules/django-types/default.nix
+++ b/pkgs/development/python-modules/django-types/default.nix
@@ -2,22 +2,22 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  poetry-core,
+  hatchling,
   types-psycopg2,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "django-types";
-  version = "0.22.0";
+  version = "0.24.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "django_types";
-    inherit version;
-    hash = "sha256-TOzJ7uhG5/8qOYvsnf5lQ+du+5IqeljF1gZLyw5qPcU=";
+    inherit (finalAttrs) version;
+    hash = "sha256-r5A96Lnuljt1lEWaeiDLjqqrF2risyROyqCJ4MVwsNE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [ types-psycopg2 ];
 
@@ -28,4 +28,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
