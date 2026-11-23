From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.fakeredis: 2.37.0 -> 2.41.0
Date: Mon, 23 Nov 2026 18:31:49 +0000
Message-ID: <592210.patch.423931df5a9d@nixpkgs.nixlore.dev>
In-Reply-To: <592210@nixpkgs.nixlore.dev>
References: <592210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592210/commits/423931df5a9ddd585e13e8a639d4612e1ffbb89f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cunla/fakeredis-py/compare/v2.37.0...v2.41.0

Changelog: https://github.com/cunla/fakeredis-py/releases/tag/v2.41.0
---
 .../python-modules/fakeredis/default.nix          | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 4f28206f30b3..cc3a5fe98810 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "fakeredis";
-  version = "2.37.0";
+  version = "2.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cunla";
     repo = "fakeredis-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5J7MJGKaiN/360xH89W58rOVVlhWxY9+P7X54wBGaKA=";
+    hash = "sha256-oY5DhpA7Umlp0MSjbxV530mY4wmIlgkOyBpqOm+SX3M=";
   };
 
   build-system = [ hatchling ];
@@ -64,15 +64,8 @@ buildPythonPackage (finalAttrs: {
   disabledTestMarks = [ "slow" ];
 
   disabledTests = [
-    # redis.exceptions.ResponseError: unknown command 'evalsha'
-    "test_async_lock"
-    # behavior change in latest valkey
-    "test_zinterstore_nan_to_zero"
-    # valkey 9.2 adds a pathhash ACL category that fakeredis does not know
-    "test_acl_cat[Strict"
-    # valkey 9.2 lets EXEC take arguments, so a bad argument outside MULTI
-    # yields "EXEC without MULTI" instead of EXECABORT
-    "test_exec_bad_arguments[Strict"
+    # redis.exceptions.ResponseError: unknown command 'eval'
+    "test_nested_replies_reach_the_client_intact"
   ];
 
   preCheck = ''
