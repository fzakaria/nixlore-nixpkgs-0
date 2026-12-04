From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.fakeredis: disable tests failing with valkey 9.2
Date: Fri, 04 Dec 2026 11:44:47 +0000
Message-ID: <597473.patch.067f2a778ede@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/067f2a778edeec08edaeae69e7960ca88b081b0e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114447.k1wR1M_Lmqi9QbdGBEz91FHh_MztsJHtBlTErZPN6II@z>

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
