From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pycoin: mark as broken on darwin
Date: Mon, 14 Sep 2026 18:50:52 +0000
Message-ID: <563295.patch.51b19237e85b@nixpkgs.nixlore.dev>
In-Reply-To: <563295@nixpkgs.nixlore.dev>
References: <563295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563295/commits/51b19237e85bd633d52a09b886332ce7561b8fcd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycoin/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
index 77e59ccad499..41a9689e24ec 100644
--- a/pkgs/development/python-modules/pycoin/default.nix
+++ b/pkgs/development/python-modules/pycoin/default.nix
@@ -5,6 +5,7 @@
   gnupg,
   setuptools,
   pytestCheckHook,
+  stdenv, # for meta.broken
 }:
 
 buildPythonPackage rec {
@@ -34,6 +35,8 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    # last successful hydra build on darwin was in 2021
+    broken = stdenv.hostPlatform.isDarwin;
     description = "Utilities for Bitcoin and altcoin addresses and transaction manipulation";
     homepage = "https://github.com/richardkiss/pycoin";
     license = lib.licenses.mit;
