From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.pycketcasts: modernize
Date: Thu, 29 Oct 2026 03:10:12 +0000
Message-ID: <580361.patch.f69665a73d80@nixpkgs.nixlore.dev>
In-Reply-To: <580361@nixpkgs.nixlore.dev>
References: <580361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580361/commits/f69665a73d80cfda788ad8b115720b284e9ac56b
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycketcasts/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycketcasts/default.nix b/pkgs/development/python-modules/pycketcasts/default.nix
index 135efcac54b9..9826b841fc2a 100644
--- a/pkgs/development/python-modules/pycketcasts/default.nix
+++ b/pkgs/development/python-modules/pycketcasts/default.nix
@@ -4,12 +4,13 @@
   fetchFromCodeberg,
   python-magic,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage {
   pname = "pycketcasts";
   version = "1.0.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "nwithan8";
@@ -18,7 +19,9 @@ buildPythonPackage {
     hash = "sha256-O4j89fE7fYPthhCH8b2gGskkelEA4mU6GvSbKIl+4Mk=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     python-magic
     requests
   ];
