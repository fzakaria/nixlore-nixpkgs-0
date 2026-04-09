From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mypy: disable broken base64 test after cpython decoder change
Date: Thu, 09 Apr 2026 19:20:22 +0000
Message-ID: <508403.patch.89079eb3a835@nixpkgs.nixlore.dev>
In-Reply-To: <508403@nixpkgs.nixlore.dev>
References: <508403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508403/commits/89079eb3a8351ae06041be0eaa6b0cdfc81dbf81
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A change to the base64 decoder in CPython 3.13.13 and 3.14.4 causes this
test to fail. At the time of writing, upstream skips the test.

Upstream issue: https://github.com/python/mypy/issues/21120
CPython issue: https://github.com/python/cpython/issues/145264
---
 pkgs/development/python-modules/mypy/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/mypy/default.nix b/pkgs/development/python-modules/mypy/default.nix
index e3cbdc382901..dcd5a1dc9031 100644
--- a/pkgs/development/python-modules/mypy/default.nix
+++ b/pkgs/development/python-modules/mypy/default.nix
@@ -121,6 +121,11 @@ buildPythonPackage rec {
     "mypyc/test/test_commandline.py"
     # fails to find hatchling
     "mypy/test/testpep561.py"
+    # A change to the base64 decoder in CPython 3.13.13 and 3.14.4 causes this
+    # test to fail. At the time of writing, upstream skips the test.
+    # Upstream issue: https://github.com/python/mypy/issues/21120
+    # CPython issue: https://github.com/python/cpython/issues/145264
+    "mypyc/test/test_run.py::TestRun::run-base64.test::testAllBase64Features_librt_experimental"
   ]
   ++ lib.optionals stdenv.hostPlatform.isi686 [
     # https://github.com/python/mypy/issues/15221
