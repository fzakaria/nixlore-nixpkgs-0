From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyjwt: fix build on sandboxed Darwin
Date: Wed, 21 Oct 2026 04:41:57 +0000
Message-ID: <576684.patch.6f8fbac55779@nixpkgs.nixlore.dev>
In-Reply-To: <576684@nixpkgs.nixlore.dev>
References: <576684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576684/commits/6f8fbac55779cbe3213c20c372df5f781c536a0b
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests require local network access:
https://gist.github.com/al3xtjames/2736b0b2087e1405229c467675fba302
---
 pkgs/development/python-modules/pyjwt/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyjwt/default.nix b/pkgs/development/python-modules/pyjwt/default.nix
index 3b6f3badea04..583becbf2581 100644
--- a/pkgs/development/python-modules/pyjwt/default.nix
+++ b/pkgs/development/python-modules/pyjwt/default.nix
@@ -48,6 +48,8 @@ buildPythonPackage (finalAttrs: {
     "test_get_jwt_set_sslcontext_default"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "jwt" ];
 
   passthru.tests = {
