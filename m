From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 78/83] python3Packages.rq: disable racy test
Date: Sun, 02 Aug 2026 06:08:26 +0000
Message-ID: <548333.patch.f7d85f7b37fd@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333/commits/f7d85f7b37fdbce3afb9b4aec3f9b4e00cd7e576
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It reaps a worker and checks if it has been removed right after, but this
is apparently racy.

(cherry picked from commit 56913ae775f990b0bc49730e5fad21c64942c917)
---
 pkgs/development/python-modules/rq/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
index 8f3c55996e7d..e3775aa4170f 100644
--- a/pkgs/development/python-modules/rq/default.nix
+++ b/pkgs/development/python-modules/rq/default.nix
@@ -76,6 +76,10 @@ buildPythonPackage (finalAttrs: {
       # PermissionError: [Errno 13] Permission denied: '/tmp/rq-tests.txt'
       "test_deleted_jobs_arent_executed"
       "test_suspend_worker_execution"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      # no delay between reaping worker and checking; racy
+      "test_reap_workers"
     ];
 
   pythonImportsCheck = [ "rq" ];
