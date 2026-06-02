From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cachey: migrate to pyproject
Date: Tue, 02 Jun 2026 23:19:48 +0000
Message-ID: <527335.patch.dd26c50ff4dc@nixpkgs.nixlore.dev>
In-Reply-To: <527335@nixpkgs.nixlore.dev>
References: <527335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527335/commits/dd26c50ff4dc9883d47d4cec8400f11aa5b18c23
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cachey/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cachey/default.nix b/pkgs/development/python-modules/cachey/default.nix
index fdfe060eefc0..0d5e4e3afe93 100644
--- a/pkgs/development/python-modules/cachey/default.nix
+++ b/pkgs/development/python-modules/cachey/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   typing-extensions,
   heapdict,
   pytestCheckHook,
@@ -9,19 +10,26 @@
 buildPythonPackage rec {
   pname = "cachey";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
+
   src = fetchFromGitHub {
     owner = "dask";
     repo = "cachey";
     rev = version;
     hash = "sha256-5USmuufrrWtmgibpfkjo9NtgN30hdl8plJfythmxM4s=";
   };
-  propagatedBuildInputs = [
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     typing-extensions
     heapdict
   ];
+
   nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "cachey" ];
+
   meta = {
     description = "Caching based on computation time and storage space";
     homepage = "https://github.com/dask/cachey/";
