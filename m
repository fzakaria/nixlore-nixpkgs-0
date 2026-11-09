From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.fakeredis: disable tests failing with valkey 9.2
Date: Mon, 09 Nov 2026 16:52:20 +0000
Message-ID: <585575.patch.067f2a778ede@nixpkgs.nixlore.dev>
In-Reply-To: <585575@nixpkgs.nixlore.dev>
References: <585575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585575/commits/067f2a778edeec08edaeae69e7960ca88b081b0e
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 504b149c44b4e895006398065bdd658bcff26a58)
---
 pkgs/development/python-modules/fakeredis/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/fakeredis/default.nix b/pkgs/development/python-modules/fakeredis/default.nix
index 24ba198e9cd3..4f28206f30b3 100644
--- a/pkgs/development/python-modules/fakeredis/default.nix
+++ b/pkgs/development/python-modules/fakeredis/default.nix
@@ -68,6 +68,11 @@ buildPythonPackage (finalAttrs: {
     "test_async_lock"
     # behavior change in latest valkey
     "test_zinterstore_nan_to_zero"
+    # valkey 9.2 adds a pathhash ACL category that fakeredis does not know
+    "test_acl_cat[Strict"
+    # valkey 9.2 lets EXEC take arguments, so a bad argument outside MULTI
+    # yields "EXEC without MULTI" instead of EXECABORT
+    "test_exec_bad_arguments[Strict"
   ];
 
   preCheck = ''
