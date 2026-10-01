From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] python3Packages.cryptography: disable problematic test
Date: Thu, 01 Oct 2026 19:14:51 +0000
Message-ID: <569137.patch.0f6aec70557c@nixpkgs.nixlore.dev>
In-Reply-To: <569137@nixpkgs.nixlore.dev>
References: <569137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569137/commits/0f6aec70557c24835aa1e16fdbc0235cf1a2ad75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the overcommit setting of the host system this test tries
to allocate up to 1 TiB of virtual memory.

(cherry picked from commit b8e8ef279380136c1ceccb4c442afec26d7ef41f)
---
 pkgs/development/python-modules/cryptography/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 41f4afb21daf..f2cff8b4ecd6 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -93,6 +93,12 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--disable-pytest-warnings" ];
 
+  disabledTests = [
+    # Tries to allocate 1 TiB with vm.overcommit_memory=1
+    # https://github.com/pyca/cryptography/pull/14782
+    "test_argon2_malloc_failure"
+  ];
+
   disabledTestPaths = [
     # save compute time by not running benchmarks
     "tests/bench"
