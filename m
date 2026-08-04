From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.dateparser: use writableTmpDirAsHomeHook
Date: Tue, 04 Aug 2026 22:46:28 +0000
Message-ID: <549328.patch.1aa35fb3778d@nixpkgs.nixlore.dev>
In-Reply-To: <549328@nixpkgs.nixlore.dev>
References: <549328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549328/commits/1aa35fb3778dfa3de6bbd38c0edd4e83af418c02
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dateparser/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
index 56a7bf1423d2..92b2c9ef5be8 100644
--- a/pkgs/development/python-modules/dateparser/default.nix
+++ b/pkgs/development/python-modules/dateparser/default.nix
@@ -18,6 +18,7 @@
   parsel,
   requests,
   ruamel-yaml,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -61,13 +62,10 @@ buildPythonPackage (finalAttrs: {
     parsel
     requests
     ruamel-yaml
+    writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
-  preCheck = ''
-    export HOME="$TEMPDIR"
-  '';
-
   # Upstream only runs the tests in tests/ in CI, others use git clone
   enabledTestPaths = [ "tests" ];
 
