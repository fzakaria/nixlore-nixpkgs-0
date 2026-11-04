From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.requests-futures: fix test shutdown hang
Date: Wed, 04 Nov 2026 05:05:06 +0000
Message-ID: <582994.patch.540b76e7e292@nixpkgs.nixlore.dev>
In-Reply-To: <582994@nixpkgs.nixlore.dev>
References: <582994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582994/commits/540b76e7e292b6fb7053ab6ad00bc5934515e907
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Once every ~20 build runs, the whole build deadlocks at the end of the
test run and never recovers until timeout kills it.

The fix is to apply a missed cleanup in one of the test classes. We
can't backport the whole upstream patch verbatim because it includes
unrelated changes. Nor we can bump the version in 26.05 because 1.1.0
had unrelated significant changes that may be unsafe to backport,
especially that late in the stable branch lifecycle.

Upstream patch:
https://github.com/ross/requests-futures/commit/16552cf70938047cc7a16119a966d1ee6e99aa36

Not-cherry-picked-because: 1.1.0 is not as safe to backport.
---
 .../requests-futures/close-test-process-pools.patch    | 10 ++++++++++
 .../python-modules/requests-futures/default.nix        |  2 ++
 2 files changed, 12 insertions(+)
 create mode 100644 pkgs/development/python-modules/requests-futures/close-test-process-pools.patch

diff --git a/pkgs/development/python-modules/requests-futures/close-test-process-pools.patch b/pkgs/development/python-modules/requests-futures/close-test-process-pools.patch
new file mode 100644
index 000000000000..9e9a06e3bd76
--- /dev/null
+++ b/pkgs/development/python-modules/requests-futures/close-test-process-pools.patch
@@ -0,0 +1,10 @@
+Backport the process-pool cleanup from:
+https://github.com/ross/requests-futures/commit/16552cf70938047cc7a16119a966d1ee6e99aa36
+
+diff --git a/tests/test_requests_futures.py b/tests/test_requests_futures.py
+--- a/tests/test_requests_futures.py
++++ b/tests/test_requests_futures.py
+@@ -185,2 +185,3 @@ class RequestsProcessPoolTestCase(TestCase):
+         self.proc_executor = ProcessPoolExecutor(max_workers=2)
++        self.addCleanup(self.proc_executor.shutdown)
+         self.session = session()
diff --git a/pkgs/development/python-modules/requests-futures/default.nix b/pkgs/development/python-modules/requests-futures/default.nix
index a58bd2237356..8d15d261ffba 100644
--- a/pkgs/development/python-modules/requests-futures/default.nix
+++ b/pkgs/development/python-modules/requests-futures/default.nix
@@ -23,6 +23,8 @@ buildPythonPackage rec {
     hash = "sha256-eUu+M9rPyvc7OaOCCnUvGliK4gicYh6hfB0Jo19Yy1g=";
   };
 
+  patches = [ ./close-test-process-pools.patch ];
+
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
