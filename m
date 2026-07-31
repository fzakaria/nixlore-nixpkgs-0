From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.three-merge: migrate to pyproject
Date: Fri, 31 Jul 2026 14:20:24 +0000
Message-ID: <547776.patch.cdb28fe5f46e@nixpkgs.nixlore.dev>
In-Reply-To: <547776@nixpkgs.nixlore.dev>
References: <547776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547776/commits/cdb28fe5f46ef0b7147de0477f9f52f161cb7508
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/three-merge/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/three-merge/default.nix b/pkgs/development/python-modules/three-merge/default.nix
index c4df05cf3d58..49e87ae61b87 100644
--- a/pkgs/development/python-modules/three-merge/default.nix
+++ b/pkgs/development/python-modules/three-merge/default.nix
@@ -2,20 +2,23 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
   diff-match-patch,
 }:
 
 buildPythonPackage rec {
   pname = "three-merge";
   version = "0.1.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     sha256 = "0w6rv7rv1zm901wbjkmm6d3vkwyf3csja9p37bb60mar8khszxk0";
   };
 
-  propagatedBuildInputs = [ diff-match-patch ];
+  build-system = [ setuptools ];
+
+  dependencies = [ diff-match-patch ];
 
   pythonImportsCheck = [ "three_merge" ];
 
