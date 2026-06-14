From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.vsts: migrate to pyproject
Date: Sun, 14 Jun 2026 17:36:35 +0000
Message-ID: <531728.patch.77a5e34b11b5@nixpkgs.nixlore.dev>
In-Reply-To: <531728@nixpkgs.nixlore.dev>
References: <531728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531728/commits/77a5e34b11b5218f8dda31d9573c5a8008e337d1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vsts/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vsts/default.nix b/pkgs/development/python-modules/vsts/default.nix
index e77ab7456ca0..3adc29a8a77b 100644
--- a/pkgs/development/python-modules/vsts/default.nix
+++ b/pkgs/development/python-modules/vsts/default.nix
@@ -3,12 +3,13 @@
   lib,
   python,
   fetchPypi,
+  setuptools,
   msrest,
 }:
 
 buildPythonPackage rec {
   version = "0.1.25";
-  format = "setuptools";
+  pyproject = true;
   pname = "vsts";
 
   src = fetchPypi {
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "15sgwqa72ynpahj101r2kc15s3dnsafg5gqx0sz3hnqz29h925ys";
   };
 
-  propagatedBuildInputs = [ msrest ];
+  build-system = [ setuptools ];
+
+  dependencies = [ msrest ];
 
   postPatch = ''
     substituteInPlace setup.py --replace "msrest>=0.6.0,<0.7.0" "msrest"
