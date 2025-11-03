From: "Oskar" <115482671+oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cocotb-bus: 0.2.1 -> unstable-2025-11-03
Date: Mon, 03 Nov 2025 17:28:30 +0000
Message-ID: <458167.patch.0c1da552f30d@nixpkgs.nixlore.dev>
In-Reply-To: <458167@nixpkgs.nixlore.dev>
References: <458167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458167/commits/0c1da552f30d2a8640febfa1a31f7f6ed9b7147e
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cocotb-bus/default.nix     | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/cocotb-bus/default.nix b/pkgs/development/python-modules/cocotb-bus/default.nix
index cfd90eb089b6..c817ebc5a3f2 100644
--- a/pkgs/development/python-modules/cocotb-bus/default.nix
+++ b/pkgs/development/python-modules/cocotb-bus/default.nix
@@ -1,24 +1,21 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "cocotb-bus";
-  version = "0.2.1";
+  version = "unstable-2025-11-03";
   format = "setuptools";
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "a197aa4b0e0ad28469c8877b41b3fb2ec0206da9f491b9276d1578ce6dd8aa8d";
+  src = fetchFromGitHub {
+    owner = "cocotb";
+    repo = "cocotb-bus";
+    rev = "f72b989bde036e677d5e9ebab3a6a21bdfe43d09";
+    hash = "sha256-4j63kOjBd+iLA2EYqLTM0oKzKksOjH2UqNgDNFvWgYw=";
   };
 
-  postPatch = ''
-    # remove circular dependency cocotb from setup.py
-    substituteInPlace setup.py --replace '"cocotb>=1.5.0.dev,<2.0"' ""
-  '';
-
   # tests require cocotb, disable for now to avoid circular dependency
   doCheck = false;
 
