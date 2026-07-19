From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ciscomobilityexpress: remove hardcoded checkPhase
Date: Sun, 19 Jul 2026 01:06:09 +0000
Message-ID: <543379.patch.057fe6946429@nixpkgs.nixlore.dev>
In-Reply-To: <543379@nixpkgs.nixlore.dev>
References: <543379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543379/commits/057fe69464292f0685f50aac16b4e9428d2b9e07
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ciscomobilityexpress/default.nix        | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/ciscomobilityexpress/default.nix b/pkgs/development/python-modules/ciscomobilityexpress/default.nix
index 502d189c17dc..fc2f4d186d96 100644
--- a/pkgs/development/python-modules/ciscomobilityexpress/default.nix
+++ b/pkgs/development/python-modules/ciscomobilityexpress/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   setuptools,
   requests,
-  python,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -23,10 +23,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [ requests ];
 
-  # tests directory is set up, but has no tests
-  checkPhase = ''
-    ${python.interpreter} -m unittest
-  '';
+  nativeCheckInputs = [ pytestCheckHook ];
 
   pythonImportsCheck = [ "ciscomobilityexpress" ];
 
