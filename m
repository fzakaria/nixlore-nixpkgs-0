From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.wavedrom: migrate to pyproject
Date: Mon, 22 Jun 2026 16:06:44 +0000
Message-ID: <534292.patch.d1cf792b4c9c@nixpkgs.nixlore.dev>
In-Reply-To: <534292@nixpkgs.nixlore.dev>
References: <534292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534292/commits/d1cf792b4c9c79a7bf7c596dfb6f449fb61c3908
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/wavedrom/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wavedrom/default.nix b/pkgs/development/python-modules/wavedrom/default.nix
index 2a041f5fb4e3..8701493455d7 100644
--- a/pkgs/development/python-modules/wavedrom/default.nix
+++ b/pkgs/development/python-modules/wavedrom/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   cairosvg,
   fetchPypi,
+  setuptools,
   pillow,
   pytestCheckHook,
   pyyaml,
@@ -16,16 +17,19 @@
 buildPythonPackage rec {
   pname = "wavedrom";
   version = "2.0.3.post3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-MntNXcpZPIElfCAv6lFvepCHR/sRUnw1nwNPW3r39Hs=";
   };
 
-  nativeBuildInputs = [ setuptools-scm ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     attrdict
     pyyaml
     svgwrite
