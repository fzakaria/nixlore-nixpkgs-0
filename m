From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bt-proximity: migrate to pyproject
Date: Sat, 06 Jun 2026 15:14:40 +0000
Message-ID: <528843.patch.2aaa03fd3093@nixpkgs.nixlore.dev>
In-Reply-To: <528843@nixpkgs.nixlore.dev>
References: <528843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528843/commits/2aaa03fd309389d17ac58ca679589337364f8708
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bt-proximity/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bt-proximity/default.nix b/pkgs/development/python-modules/bt-proximity/default.nix
index d153cd94a6b0..5f08ce1b433c 100644
--- a/pkgs/development/python-modules/bt-proximity/default.nix
+++ b/pkgs/development/python-modules/bt-proximity/default.nix
@@ -2,13 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   pybluez,
 }:
 
 buildPythonPackage rec {
   pname = "bt-proximity";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "bt_proximity";
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "0xlif91vblbz065531yjf8nmlcahrl4q5pz52bc1jmzz7iv9hpgq";
   };
 
-  propagatedBuildInputs = [ pybluez ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pybluez ];
 
   # there are no tests
   doCheck = false;
