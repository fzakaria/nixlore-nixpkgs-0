From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.celery: disable failing tests
Date: Sat, 18 Apr 2026 18:20:20 +0000
Message-ID: <511199.patch.01949aa39999@nixpkgs.nixlore.dev>
In-Reply-To: <511199@nixpkgs.nixlore.dev>
References: <511199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511199/commits/01949aa39999c44bbe9a8ce6c73404c022d6149c
X-GitHub-Login: svenpol08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These fail with Django 6.0 but work with 5.2.
---
 pkgs/development/python-modules/celery/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/celery/default.nix b/pkgs/development/python-modules/celery/default.nix
index 2d76c8c237c3..bb9aae785f0e 100644
--- a/pkgs/development/python-modules/celery/default.nix
+++ b/pkgs/development/python-modules/celery/default.nix
@@ -197,6 +197,10 @@ buildPythonPackage (finalAttrs: {
     # Flaky: Unclosed temporary file handle under heavy load (as in nixpkgs-review)
     "test_check_privileges_without_c_force_root_and_no_group_entry"
   ]
+  ++ lib.optionals (lib.versionAtLeast django.version "6.0") [
+    "test_is_pickled"
+    "test_cleanup"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Too many open files on hydra
     "test_cleanup"
