From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.glytools: migrate to pyproject
Date: Tue, 21 Jul 2026 22:29:45 +0000
Message-ID: <544353.patch.2ba1187f6499@nixpkgs.nixlore.dev>
In-Reply-To: <544353@nixpkgs.nixlore.dev>
References: <544353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544353/commits/2ba1187f6499015b27190040892fcafe87d29b0c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/glyphtools/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/glyphtools/default.nix b/pkgs/development/python-modules/glyphtools/default.nix
index df2ee43ae348..aca7ffcb93bd 100644
--- a/pkgs/development/python-modules/glyphtools/default.nix
+++ b/pkgs/development/python-modules/glyphtools/default.nix
@@ -5,19 +5,22 @@
   beziers,
   glyphslib,
   numpy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "glyphtools";
   version = "0.8.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-PXwXHWMJbsi6ZtN+daaXAnlw3gV5DFAhyRxdBa7UP+M=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     beziers
     glyphslib
     numpy
