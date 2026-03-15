From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.gnupg: fix flaky tests with upstream patches
Date: Sun, 15 Mar 2026 15:14:15 +0000
Message-ID: <500098.patch.f6ef0e9259c3@nixpkgs.nixlore.dev>
In-Reply-To: <500098@nixpkgs.nixlore.dev>
References: <500098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500098/commits/f6ef0e9259c3ed8d2626ad3189036cdd153aebbc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the local `missing-new-line-test.patch` with two upstream commits:

- 4b9160b: fixes `--TEST--n` typos in 7 test files that caused the PHP
  test runner to report them as BORKED
- 6eda368: fixes clearsign test expectations to accept both with and
  without trailing newline, handling FreePG-patched GnuPG

https://github.com/php-gnupg/php-gnupg/issues/62
(cherry picked from commit 198d6043fa631d3d7c8336e9e9700ad4e055d15a)
---
 .../php-packages/gnupg/default.nix            | 16 ++++++++++-
 .../gnupg/missing-new-line-test.patch         | 28 -------------------
 2 files changed, 15 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/development/php-packages/gnupg/missing-new-line-test.patch

diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
index 9cfa7e0eaafb..4476f7a88ea6 100644
--- a/pkgs/development/php-packages/gnupg/default.nix
+++ b/pkgs/development/php-packages/gnupg/default.nix
@@ -6,6 +6,7 @@
   gnupg,
   php,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 let
@@ -41,11 +42,24 @@ buildPecl {
     substituteInPlace tests/gnupg_oo_init_file_name.phpt \
       --replace-fail '/usr/bin/gpg' '${gnupg}/bin/gpg' \
       --replace-fail 'string(12)' 'string(${toString (lib.stringLength "${gnupg}/bin/gpg")})'
+    # Suppress warnings from unlinking socket files that gpg-agent may have
+    # already removed during shutdown (TOCTOU race in cleanup code).
+    substituteInPlace tests/gnupgt.inc \
+      --replace-fail 'unlink(' '@unlink('
   '';
 
   patches = [
     # https://github.com/php-gnupg/php-gnupg/issues/62
-    ./missing-new-line-test.patch
+    (fetchpatch {
+      name = "fix-test-typos.patch";
+      url = "https://github.com/php-gnupg/php-gnupg/commit/4b9160b94df1d831d7bcc4f980cb8969d9ab5c11.patch";
+      hash = "sha256-fJ/H1tbwMuLUpdWe0+oPyzhBFAsjG2QzmZSiuIsMekY=";
+    })
+    (fetchpatch {
+      name = "fix-clearsign-newline-test.patch";
+      url = "https://github.com/php-gnupg/php-gnupg/commit/6eda368b55044343349a8e76f6beda3ad54660dc.patch";
+      hash = "sha256-/c+cxfAj3Cg7m2+sFiHWQr4R9atPypQuAUVyAOI8ZeM=";
+    })
   ];
 
   doCheck = true;
diff --git a/pkgs/development/php-packages/gnupg/missing-new-line-test.patch b/pkgs/development/php-packages/gnupg/missing-new-line-test.patch
deleted file mode 100644
index 5a31f7c931d5..000000000000
--- a/pkgs/development/php-packages/gnupg/missing-new-line-test.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/tests/gnupg_oo_sign_clear.phpt b/tests/gnupg_oo_sign_clear.phpt
-index 4f9b79c..05fda25 100644
---- a/tests/gnupg_oo_sign_clear.phpt
-+++ b/tests/gnupg_oo_sign_clear.phpt
-@@ -38,8 +38,7 @@ array(1) {
-     int(0)
-   }
- }
--string(8) "foo bar
--"
-+string(7) "foo bar"
- --CLEAN--
- <?php
- require_once "gnupgt.inc";
-diff --git a/tests/gnupg_res_sign_clear.phpt b/tests/gnupg_res_sign_clear.phpt
-index 71dd6c2..74fd26d 100644
---- a/tests/gnupg_res_sign_clear.phpt
-+++ b/tests/gnupg_res_sign_clear.phpt
-@@ -36,8 +36,7 @@ array(1) {
-     int(0)
-   }
- }
--string(8) "foo bar
--"
-+string(7) "foo bar"
- --CLEAN--
- <?php
- require_once "gnupgt.inc";
\ No newline at end of file
