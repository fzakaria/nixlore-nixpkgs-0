From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python313Packages.arrayqueues: modernize
Date: Fri, 22 Aug 2025 21:55:16 +0000
Message-ID: <435997.patch.746b93d7c5fe@nixpkgs.nixlore.dev>
In-Reply-To: <435997@nixpkgs.nixlore.dev>
References: <435997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435997/commits/746b93d7c5fecdda452c3ee6bd9dd36a11a92e7b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/arrayqueues/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arrayqueues/default.nix b/pkgs/development/python-modules/arrayqueues/default.nix
index abd9eb547d3d..fc21ec2ee587 100644
--- a/pkgs/development/python-modules/arrayqueues/default.nix
+++ b/pkgs/development/python-modules/arrayqueues/default.nix
@@ -4,12 +4,13 @@
   fetchPypi,
   isPy3k,
   numpy,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "arrayqueues";
   version = "1.4.1";
-  format = "setuptools";
+  pyproject = true;
   disabled = !isPy3k;
 
   src = fetchPypi {
@@ -17,7 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-7I+5BQO/gsvTREDkBfxrMblw3JPfY48S4KI4PCGPtFY=";
   };
 
-  propagatedBuildInputs = [ numpy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ numpy ];
 
   meta = {
     homepage = "https://github.com/portugueslab/arrayqueues";
