From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.fritzconnection: migrate to writableTmpDirAsHomeHook
Date: Thu, 29 Jan 2026 21:17:04 +0000
Message-ID: <485141.patch.a2bf4fb00cca@nixpkgs.nixlore.dev>
In-Reply-To: <485141@nixpkgs.nixlore.dev>
References: <485141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485141/commits/a2bf4fb00ccad35a4c05496a98995c7574a52f35
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fritzconnection/default.nix         | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/fritzconnection/default.nix b/pkgs/development/python-modules/fritzconnection/default.nix
index 3afbbdc6d3be..1de0d06e5db5 100644
--- a/pkgs/development/python-modules/fritzconnection/default.nix
+++ b/pkgs/development/python-modules/fritzconnection/default.nix
@@ -6,6 +6,7 @@
   requests,
   segno,
   setuptools,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -28,11 +29,10 @@ buildPythonPackage (finalAttrs: {
     qr = [ segno ];
   };
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  preCheck = ''
-    export HOME=$TEMP
-  '';
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   pythonImportsCheck = [ "fritzconnection" ];
 
