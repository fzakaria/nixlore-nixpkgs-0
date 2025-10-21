From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyrate-limiter: tests cleanup
Date: Tue, 21 Oct 2025 02:49:35 +0000
Message-ID: <454074.patch.c25f397f3630@nixpkgs.nixlore.dev>
In-Reply-To: <454074@nixpkgs.nixlore.dev>
References: <454074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454074/commits/c25f397f3630744ad0553d2613e292168b43527c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyrate-limiter/default.nix            | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyrate-limiter/default.nix b/pkgs/development/python-modules/pyrate-limiter/default.nix
index 0bda8a11a418..6448e8635840 100644
--- a/pkgs/development/python-modules/pyrate-limiter/default.nix
+++ b/pkgs/development/python-modules/pyrate-limiter/default.nix
@@ -65,18 +65,17 @@ buildPythonPackage (finalAttrs: {
     redisTestHook
   ];
 
+  # Timing-sensitive, fails under load
+  # https://github.com/vutran1710/PyrateLimiter/issues/245
+  disabledTests = [ "test_limiter_01" ];
+
   disabledTestPaths = [
     # Slow: > 1.5 seconds/test run standalone on a fast machine
     # (Apple M3 Max with highest performance settings and 36GB RAM)
     # and/or hang under load
-    # https://github.com/vutran1710/PyrateLimiter/issues/245
     # https://github.com/vutran1710/PyrateLimiter/issues/247
     "tests/test_bucket_all.py"
-    "tests/test_bucket_factory.py"
-    "tests/test_limiter.py"
-    "tests/test_multiprocessing.py"
     "tests/test_postgres_concurrent.py"
-    "tests/test_multi_bucket.py"
   ];
 
   # For redisTestHook
