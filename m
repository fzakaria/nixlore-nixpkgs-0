From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/40] python3Packages.python-magnumclient: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:31:54 +0000
Message-ID: <549305.patch.f8f41068ee62@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/f8f41068ee62cc68f9b429683196070c30b8fe61
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-magnumclient/default.nix     | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/python-magnumclient/default.nix b/pkgs/development/python-modules/python-magnumclient/default.nix
index 1e28715cd7d0..dfbfbb4e89b2 100644
--- a/pkgs/development/python-modules/python-magnumclient/default.nix
+++ b/pkgs/development/python-modules/python-magnumclient/default.nix
@@ -22,7 +22,7 @@
   requests,
   setuptools,
   sphinxHook,
-  stestr,
+  stestrCheckHook,
   stevedore,
   testtools,
 }:
@@ -74,16 +74,10 @@ buildPythonPackage rec {
     osprofiler
     oslotest
     requests-mock
-    stestr
+    stestrCheckHook
     testtools
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "magnumclient" ];
 
   meta = {
