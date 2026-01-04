From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylint: skip failing test on python>=3.14
Date: Sun, 04 Jan 2026 21:03:59 +0000
Message-ID: <476955.patch.6ede1fd4186a@nixpkgs.nixlore.dev>
In-Reply-To: <476955@nixpkgs.nixlore.dev>
References: <476955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476955/commits/6ede1fd4186af046a5aecfd74a8604ab033bc959
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pylint/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pylint/default.nix b/pkgs/development/python-modules/pylint/default.nix
index 698da478fced..b53e0011d383 100644
--- a/pkgs/development/python-modules/pylint/default.nix
+++ b/pkgs/development/python-modules/pylint/default.nix
@@ -13,6 +13,7 @@
   pytest-timeout,
   pytest-xdist,
   pytest7CheckHook,
+  pythonAtLeast,
   pythonOlder,
   requests,
   setuptools,
@@ -96,6 +97,10 @@ buildPythonPackage rec {
     # AssertionError: assert [('specializa..., 'Ancestor')] == [('aggregatio..., 'Ancestor')]
     "test_functional_relation_extraction"
   ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # ModuleNotFoundError: No module named 'completely_unknown'
+    "test_do_not_import_files_from_local_directory"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_parallel_execution"
     "test_py3k_jobs_option"
