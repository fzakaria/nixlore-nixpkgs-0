From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.sourmash: fix build by using system rocksdb
Date: Sat, 09 May 2026 17:51:51 +0000
Message-ID: <518451.patch.110a4049ef2d@nixpkgs.nixlore.dev>
In-Reply-To: <518451@nixpkgs.nixlore.dev>
References: <518451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518451/commits/110a4049ef2d58dd23c668b173f0f0839aec8eec
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sourmash/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/sourmash/default.nix b/pkgs/development/python-modules/sourmash/default.nix
index 4f3b9eb669f1..f0fb2c10bb3b 100644
--- a/pkgs/development/python-modules/sourmash/default.nix
+++ b/pkgs/development/python-modules/sourmash/default.nix
@@ -4,6 +4,7 @@
   buildPythonPackage,
   stdenv,
   rustPlatform,
+  rocksdb_9_10,
   bitstring,
   cachetools,
   cffi,
@@ -18,6 +19,9 @@
   pyyaml,
   pytestCheckHook,
 }:
+let
+  rocksdb = rocksdb_9_10;
+in
 buildPythonPackage rec {
   pname = "sourmash";
   version = "4.9.4";
@@ -41,6 +45,11 @@ buildPythonPackage rec {
 
   buildInputs = [ iconv ];
 
+  env = {
+    ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
+    ROCKSDB_LIB_DIR = "${rocksdb}/lib";
+  };
+
   propagatedBuildInputs = [
     bitstring
     cachetools
