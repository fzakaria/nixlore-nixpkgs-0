From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-admin-datta: format to pyproject
Date: Mon, 10 Aug 2026 02:09:27 +0000
Message-ID: <550979.patch.d7e72246f178@nixpkgs.nixlore.dev>
In-Reply-To: <550979@nixpkgs.nixlore.dev>
References: <550979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550979/commits/d7e72246f178c635d0a7b1370ea8e64edd70edbc
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/django-admin-datta/default.nix          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-admin-datta/default.nix b/pkgs/development/python-modules/django-admin-datta/default.nix
index 11916beacbcc..45b5a626f49e 100644
--- a/pkgs/development/python-modules/django-admin-datta/default.nix
+++ b/pkgs/development/python-modules/django-admin-datta/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   django,
+  setuptools,
   fetchPypi,
 }:
 
 buildPythonPackage rec {
   pname = "django-admin-datta";
   version = "1.0.19";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-65fUrV4FIbuVvNX93rgOCMjz4CoozMHEEVpzJqtbhKY=";
   };
 
-  propagatedBuildInputs = [ django ];
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
 
   # no tests
   doCheck = false;
