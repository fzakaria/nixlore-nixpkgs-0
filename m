From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bluepy-devices: migrate to pyproject
Date: Sat, 06 Jun 2026 15:04:25 +0000
Message-ID: <528824.patch.5c42544d3a93@nixpkgs.nixlore.dev>
In-Reply-To: <528824@nixpkgs.nixlore.dev>
References: <528824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528824/commits/5c42544d3a93855767a93a47182d289ccbb792f2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bluepy-devices/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bluepy-devices/default.nix b/pkgs/development/python-modules/bluepy-devices/default.nix
index ea87fd9d0ca2..aec402dfbf1d 100644
--- a/pkgs/development/python-modules/bluepy-devices/default.nix
+++ b/pkgs/development/python-modules/bluepy-devices/default.nix
@@ -3,12 +3,13 @@
   bluepy,
   buildPythonPackage,
   fetchPypi,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bluepy-devices";
   version = "0.2.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "bluepy_devices";
@@ -16,7 +17,9 @@ buildPythonPackage rec {
     sha256 = "02zzzivxq2vifgs65m2rm8pqlsbzsbc419c032irzvfxjx539mr8";
   };
 
-  propagatedBuildInputs = [ bluepy ];
+  build-system = [ setuptools ];
+
+  dependencies = [ bluepy ];
 
   # Project has no test
   doCheck = false;
