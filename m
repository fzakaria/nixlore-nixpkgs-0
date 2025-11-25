From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] phpExtensions.gnupg: fetch patch
Date: Tue, 25 Nov 2025 08:58:18 +0000
Message-ID: <464851.patch.b7c5af82bcef@nixpkgs.nixlore.dev>
In-Reply-To: <464851@nixpkgs.nixlore.dev>
References: <464851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464851/commits/b7c5af82bcefd94e9e89d01d66a7fab16b2878b2
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../php-packages/gnupg/default.nix            | 11 ++++++--
 .../gnupg/missing-new-line-test.patch         | 28 -------------------
 2 files changed, 9 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/development/php-packages/gnupg/missing-new-line-test.patch

diff --git a/pkgs/development/php-packages/gnupg/default.nix b/pkgs/development/php-packages/gnupg/default.nix
index 9cfa7e0eaafb..7c3d8fafcb5f 100644
--- a/pkgs/development/php-packages/gnupg/default.nix
+++ b/pkgs/development/php-packages/gnupg/default.nix
@@ -6,6 +6,7 @@
   gnupg,
   php,
   fetchFromGitHub,
+  fetchpatch,
 }:
 
 let
@@ -44,8 +45,14 @@ buildPecl {
   '';
 
   patches = [
-    # https://github.com/php-gnupg/php-gnupg/issues/62
-    ./missing-new-line-test.patch
+    (fetchpatch {
+      url = "https://github.com/php-gnupg/php-gnupg/commit/6eda368b55044343349a8e76f6beda3ad54660dc.patch";
+      hash = "sha256-/c+cxfAj3Cg7m2+sFiHWQr4R9atPypQuAUVyAOI8ZeM=";
+    })
+    (fetchpatch {
+      url = "https://github.com/php-gnupg/php-gnupg/commit/4b9160b94df1d831d7bcc4f980cb8969d9ab5c11.patch";
+      hash = "sha256-fJ/H1tbwMuLUpdWe0+oPyzhBFAsjG2QzmZSiuIsMekY=";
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
