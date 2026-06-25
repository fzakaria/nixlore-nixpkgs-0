From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cryptography: disable tests failing with overcommit
Date: Thu, 25 Jun 2026 23:24:55 +0000
Message-ID: <535423.patch.fbc8fd8ee3a0@nixpkgs.nixlore.dev>
In-Reply-To: <535423@nixpkgs.nixlore.dev>
References: <535423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535423/commits/fbc8fd8ee3a085a4dbe937d6d579a07aabc77a93
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cryptography/default.nix      | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 56fb295e6dd9..148402b9ce78 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  fetchpatch,
   buildPythonPackage,
   callPackage,
   setuptools,
@@ -36,6 +37,15 @@ buildPythonPackage rec {
     hash = "sha256-mp+1Fw8xNBJD1DM8obAqYBP8erxXiP768+ifqRN1Uqs=";
   };
 
+  patches = [
+    (fetchpatch {
+      # Add test marks where malloc failure is expected on systems with overcommit enabled
+      name = "malloc-overcommit-mark.patch";
+      url = "https://github.com/pyca/cryptography/commit/2efeba9cc67809b67e659bea8eaea680df2135e8.patch";
+      hash = "sha256-06Z+sk2JTJ50CCnPf2vXyPL5BZeI98oc43LpccenzNg=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "--benchmark-disable" ""
@@ -71,12 +81,6 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--disable-pytest-warnings" ];
 
-  disabledTests = [
-    # Tries to allocate 1 TiB with vm.overcommit_memory=1
-    # https://github.com/pyca/cryptography/pull/14782
-    "test_argon2_malloc_failure"
-  ];
-
   disabledTestPaths = [
     # save compute time by not running benchmarks
     "tests/bench"
