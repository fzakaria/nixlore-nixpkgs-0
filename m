From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/23] python3Packages.python-zaqarclient: 4.4.0 -> 4.7.0
Date: Fri, 30 Oct 2026 11:21:36 +0000
Message-ID: <580938.patch.c3f87abb157f@nixpkgs.nixlore.dev>
In-Reply-To: <580938@nixpkgs.nixlore.dev>
References: <580938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580938/commits/c3f87abb157f9a954c989cdfdf3f4d3aff5c61e7
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openstack/python-zaqarclient/compare/4.4.0...4.7.0
---
 .../python-modules/python-zaqarclient/default.nix    | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-zaqarclient/default.nix b/pkgs/development/python-modules/python-zaqarclient/default.nix
index c8eab750749f..a7b7e29f31e4 100644
--- a/pkgs/development/python-modules/python-zaqarclient/default.nix
+++ b/pkgs/development/python-modules/python-zaqarclient/default.nix
@@ -17,18 +17,19 @@
   sphinxHook,
   stestrCheckHook,
   stevedore,
+  websocket-client,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "python-zaqarclient";
-  version = "4.4.0";
+  version = "4.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openstack";
     repo = "python-zaqarclient";
     tag = finalAttrs.version;
-    hash = "sha256-bxB6f3HgTPeMkMYg+yEzkgHBkXPb6UMuKBo9XC74O/U=";
+    hash = "sha256-atUQs3helpHj+j1q1fNCgSGED5bbi/d41lIJUWlSLkg=";
   };
 
   # Manually set version since pbr wants to get it from git (not in a tarball)
@@ -57,11 +58,16 @@ buildPythonPackage (finalAttrs: {
     stevedore
   ];
 
+  optional-dependencies = {
+    websocket = [ websocket-client ];
+  };
+
   nativeCheckInputs = [
     ddt
     requests-mock
     stestrCheckHook
-  ];
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.websocket;
 
   pythonImportsCheck = [ "zaqarclient" ];
 
