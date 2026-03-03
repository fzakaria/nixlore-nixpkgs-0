From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.etelemetry: correctly set version in .dist-info file
Date: Tue, 03 Mar 2026 06:13:41 +0000
Message-ID: <496102.patch.b39d166a0e0d@nixpkgs.nixlore.dev>
In-Reply-To: <496102@nixpkgs.nixlore.dev>
References: <496102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496102/commits/b39d166a0e0d9e0cd929e11dbe6fe8507abbee44
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously was being set to "0+unknown"
---
 pkgs/development/python-modules/etelemetry/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/etelemetry/default.nix b/pkgs/development/python-modules/etelemetry/default.nix
index 533f1508a45a..a6fa4ebc6c22 100644
--- a/pkgs/development/python-modules/etelemetry/default.nix
+++ b/pkgs/development/python-modules/etelemetry/default.nix
@@ -21,9 +21,15 @@ buildPythonPackage rec {
     hash = "sha256-UaE5JQhv2AtzXKY7YD2/g6Kj1igKhmnY3zlf1P9B/iQ=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace setup.py --replace-fail "versioneer.get_version()" "'${version}'"
+  '';
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     ci-info
     ci-py
     requests
