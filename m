From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.cryptography: disable problematic test
Date: Sun, 17 May 2026 21:10:36 +0000
Message-ID: <521373.patch.b8e8ef279380@nixpkgs.nixlore.dev>
In-Reply-To: <521373@nixpkgs.nixlore.dev>
References: <521373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521373/commits/b8e8ef279380136c1ceccb4c442afec26d7ef41f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depending on the overcommit setting of the host system this test tries
to allocate up to 1 TiB of virtual memory.
---
 pkgs/development/python-modules/cryptography/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 729c1801daa7..56fb295e6dd9 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -71,6 +71,12 @@ buildPythonPackage rec {
 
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
