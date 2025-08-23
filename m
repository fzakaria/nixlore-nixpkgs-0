From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycayennelpp: fix eval
Date: Sat, 23 Aug 2025 23:32:18 +0000
Message-ID: <436313.patch.86c480b259a2@nixpkgs.nixlore.dev>
In-Reply-To: <436313@nixpkgs.nixlore.dev>
References: <436313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436313/commits/86c480b259a26d175f62ef24f6e7f69c4177b1b3
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycayennelpp/default.nix           | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pycayennelpp/default.nix b/pkgs/development/python-modules/pycayennelpp/default.nix
index 70cc78370db0..96a72e2d7f12 100644
--- a/pkgs/development/python-modules/pycayennelpp/default.nix
+++ b/pkgs/development/python-modules/pycayennelpp/default.nix
@@ -1,22 +1,21 @@
 {
   lib,
-  python3Packages,
+  buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
-python3Packages.buildPythonPackage rec {
+buildPythonPackage rec {
   pname = "pycayennelpp";
   version = "2.4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "1cc6lz28aa57gs74767xyd3i370lwx046yb5a1nfch6fk3kf7xdx";
   };
 
-  nativeBuildInputs = with python3Packages; [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
   # Patch setup.py to remove pytest-runner
   postPatch = ''
