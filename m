From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.webencodings: migrate to pyproject
Date: Fri, 19 Jun 2026 12:51:25 +0000
Message-ID: <533286.patch.50c91bec77cb@nixpkgs.nixlore.dev>
In-Reply-To: <533286@nixpkgs.nixlore.dev>
References: <533286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533286/commits/50c91bec77cb1b20b7598fa84dd67ae302513a18
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/webencodings/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/webencodings/default.nix b/pkgs/development/python-modules/webencodings/default.nix
index 334ba54b0ba5..cae2c88a92a3 100644
--- a/pkgs/development/python-modules/webencodings/default.nix
+++ b/pkgs/development/python-modules/webencodings/default.nix
@@ -2,19 +2,22 @@
   buildPythonPackage,
   lib,
   fetchPypi,
+  setuptools,
   pytest,
 }:
 
 buildPythonPackage rec {
   pname = "webencodings";
   version = "0.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "b36a1c245f2d304965eb4e0a82848379241dc04b865afcc4aab16748587e1923";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytest ];
 
   checkPhase = ''
