From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.txaio: modernize
Date: Mon, 29 Sep 2025 19:10:33 +0000
Message-ID: <447275.patch.de51e822917a@nixpkgs.nixlore.dev>
In-Reply-To: <447275@nixpkgs.nixlore.dev>
References: <447275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447275/commits/de51e822917a52f77133333e084536d537b0bfbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/txaio/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/txaio/default.nix b/pkgs/development/python-modules/txaio/default.nix
index 59d22b406146..aea06dfb90c3 100644
--- a/pkgs/development/python-modules/txaio/default.nix
+++ b/pkgs/development/python-modules/txaio/default.nix
@@ -5,7 +5,7 @@
   mock,
   pytest-asyncio,
   pytestCheckHook,
-  pythonOlder,
+  setuptools,
   twisted,
   zope-interface,
 }:
@@ -13,16 +13,16 @@
 buildPythonPackage rec {
   pname = "txaio";
   version = "25.9.2";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-5CAEoHfALrWBn/AEpJieSdsRODZwhDDVnLE9Mb0wkJk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     twisted
     zope-interface
   ];
