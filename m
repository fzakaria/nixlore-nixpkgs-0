From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vigra: 1.12.1 -> 1.12.2
Date: Sat, 30 Aug 2025 10:57:15 +0000
Message-ID: <438583.patch.913de6a9babf@nixpkgs.nixlore.dev>
In-Reply-To: <438583@nixpkgs.nixlore.dev>
References: <438583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438583/commits/913de6a9babf35c083782c521f2001ded8aa1c3e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vigra/default.nix  | 10 ++-------
 .../libraries/vigra/fix-llvm-19-1.patch       | 22 -------------------
 .../libraries/vigra/fix-llvm-19-2.patch       | 22 -------------------
 3 files changed, 2 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/development/libraries/vigra/fix-llvm-19-1.patch
 delete mode 100644 pkgs/development/libraries/vigra/fix-llvm-19-2.patch

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index fa49017c431b..04115bc7a536 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -22,21 +22,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "vigra";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "ukoethe";
     repo = "vigra";
     tag = "Version-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
-    hash = "sha256-ZmHj1BSyoMBCuxI5hrRiBEb5pDUsGzis+T5FSX27UN8=";
+    hash = "sha256-E+O5NbDX1ycDJTht6kW8JzYnhEL6Wd1xp0rcLpdm2HQ=";
   };
 
-  patches = [
-    # Patches to fix compiling on LLVM 19 from https://github.com/ukoethe/vigra/pull/592
-    ./fix-llvm-19-1.patch
-    ./fix-llvm-19-2.patch
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [
     boost
diff --git a/pkgs/development/libraries/vigra/fix-llvm-19-1.patch b/pkgs/development/libraries/vigra/fix-llvm-19-1.patch
deleted file mode 100644
index 543f0752e84f..000000000000
--- a/pkgs/development/libraries/vigra/fix-llvm-19-1.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From c04362c082f35e87afbc9441dd2b3821de179055 Mon Sep 17 00:00:00 2001
-From: Lukas N Wirz <lnwirz@chem.helsinki.fi>
-Date: Sat, 9 Nov 2024 23:15:40 +0200
-Subject: [PATCH] fix --this typo
-
----
- include/vigra/multi_iterator_coupled.hxx | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/vigra/multi_iterator_coupled.hxx b/include/vigra/multi_iterator_coupled.hxx
-index 6831dad5d..9e6ca3c62 100644
---- a/include/vigra/multi_iterator_coupled.hxx
-+++ b/include/vigra/multi_iterator_coupled.hxx
-@@ -490,7 +490,7 @@ class CoupledScanOrderIterator<N, HANDLES, 0>
-     CoupledScanOrderIterator operator--(int)
-     {
-         CoupledScanOrderIterator res(*this);
--        --this;
-+        std::advance(this, -1);
-         return res;
-     }
- 
diff --git a/pkgs/development/libraries/vigra/fix-llvm-19-2.patch b/pkgs/development/libraries/vigra/fix-llvm-19-2.patch
deleted file mode 100644
index 92e730655fb7..000000000000
--- a/pkgs/development/libraries/vigra/fix-llvm-19-2.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 191c09c2b086e1b0ab0ca1088e48e35fe492c620 Mon Sep 17 00:00:00 2001
-From: Lukas N Wirz <lnwirz@chem.helsinki.fi>
-Date: Sun, 10 Nov 2024 16:01:46 +0200
-Subject: [PATCH] typo
-
----
- include/vigra/multi_iterator_coupled.hxx | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/include/vigra/multi_iterator_coupled.hxx b/include/vigra/multi_iterator_coupled.hxx
-index 9e6ca3c62..1cb401897 100644
---- a/include/vigra/multi_iterator_coupled.hxx
-+++ b/include/vigra/multi_iterator_coupled.hxx
-@@ -490,7 +490,7 @@ class CoupledScanOrderIterator<N, HANDLES, 0>
-     CoupledScanOrderIterator operator--(int)
-     {
-         CoupledScanOrderIterator res(*this);
--        std::advance(this, -1);
-+        std::advance(*this, -1);
-         return res;
-     }
- 
