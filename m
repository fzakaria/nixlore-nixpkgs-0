From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyhepmc: fix build
Date: Fri, 29 May 2026 21:14:12 +0000
Message-ID: <525710.patch.418a5391c084@nixpkgs.nixlore.dev>
In-Reply-To: <525710@nixpkgs.nixlore.dev>
References: <525710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525710/commits/418a5391c084e80fe11875af756809858e2217d9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyhepmc/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyhepmc/default.nix b/pkgs/development/python-modules/pyhepmc/default.nix
index 4e34a3bc239c..296e97d839c3 100644
--- a/pkgs/development/python-modules/pyhepmc/default.nix
+++ b/pkgs/development/python-modules/pyhepmc/default.nix
@@ -5,6 +5,7 @@
   cmake,
   setuptools,
   setuptools-scm,
+  backports-zstd,
   numpy,
   pybind11,
   wheel,
@@ -34,7 +35,10 @@ buildPythonPackage rec {
 
   buildInputs = [ pybind11 ];
 
-  propagatedBuildInputs = [ numpy ];
+  dependencies = [
+    backports-zstd
+    numpy
+  ];
 
   dontUseCmakeConfigure = true;
 
