From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.django-ranged-response: migrate to pyproject
Date: Sun, 30 Aug 2026 15:16:51 +0000
Message-ID: <558082.patch.7a8edac0b573@nixpkgs.nixlore.dev>
In-Reply-To: <558082@nixpkgs.nixlore.dev>
References: <558082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558082/commits/7a8edac0b573fc408ce724a9fbe6ba97a3b6cd7a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/515974
---
 .../python-modules/django-ranged-response/default.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-ranged-response/default.nix b/pkgs/development/python-modules/django-ranged-response/default.nix
index 3a2a7da1291f..51a98a1212dd 100644
--- a/pkgs/development/python-modules/django-ranged-response/default.nix
+++ b/pkgs/development/python-modules/django-ranged-response/default.nix
@@ -2,23 +2,26 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   django,
 }:
 
 buildPythonPackage rec {
   pname = "django-ranged-response";
   version = "0.2.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "11gr3jpmb5rvg3scv026kjwwkmnxwivgq5ypxadnnc9p58szy7zp";
   };
 
+  build-system = [ setuptools ];
+
   # tests not included in PyPi package, github source is not up to date with 0.2.0
   doCheck = false;
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   meta = {
     description = "Modified FileResponse that returns `Content-Range` headers with the HTTP response, so browsers (read Safari 9+) that request the file, can stream the response properly";
