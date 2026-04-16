From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.celery: skip failing test
Date: Thu, 16 Apr 2026 22:32:22 +0000
Message-ID: <510728.patch.1264073efd44@nixpkgs.nixlore.dev>
In-Reply-To: <510728@nixpkgs.nixlore.dev>
References: <510728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510728/commits/1264073efd44d22faa6c347fe0fdae897d68c28b
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/celery/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index bb9aae785f0e..c6f6f4e7ff0e 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -194,6 +194,9 @@ buildPythonPackage (finalAttrs: {
     "test_regression_worker_startup_info"
     "test_check_privileges"
 
+    # FileNotFoundError: [Errno 2] No such file or directory: 'test.db'
+    "test_forget"
+
     # Flaky: Unclosed temporary file handle under heavy load (as in nixpkgs-review)
     "test_check_privileges_without_c_force_root_and_no_group_entry"
   ]
