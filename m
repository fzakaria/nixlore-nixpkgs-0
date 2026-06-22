From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xmljson: migrate to pyproject
Date: Mon, 22 Jun 2026 16:28:43 +0000
Message-ID: <534302.patch.8a90480cfe39@nixpkgs.nixlore.dev>
In-Reply-To: <534302@nixpkgs.nixlore.dev>
References: <534302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534302/commits/8a90480cfe39bada6f87d23acd8902efdc090e4d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xmljson/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xmljson/default.nix b/pkgs/development/python-modules/xmljson/default.nix
index 42aba72a328f..79701ad7f75a 100644
--- a/pkgs/development/python-modules/xmljson/default.nix
+++ b/pkgs/development/python-modules/xmljson/default.nix
@@ -2,19 +2,22 @@
   buildPythonPackage,
   fetchPypi,
   lib,
+  setuptools,
   lxml,
 }:
 
 buildPythonPackage rec {
   pname = "xmljson";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "b4158e66aa1e62ee39f7f80eb2fe4f767670ba3c0d5de9804420dc53427fdec8";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ lxml ];
 
   meta = {
