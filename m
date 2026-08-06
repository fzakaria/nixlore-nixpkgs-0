From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] protobuf: Apply patch to fix BoolKeys test big-endian
Date: Thu, 06 Aug 2026 12:54:17 +0000
Message-ID: <549867.patch.717c0b5b7da5@nixpkgs.nixlore.dev>
In-Reply-To: <549867@nixpkgs.nixlore.dev>
References: <549867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549867/commits/717c0b5b7da5d4f9b8f3359d4c53d49828ab5019
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../protobuf/fix-BoolKeys-test-on-be.patch    | 32 +++++++++++++++++++
 .../libraries/protobuf/generic.nix            |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/libraries/protobuf/fix-BoolKeys-test-on-be.patch

diff --git a/pkgs/development/libraries/protobuf/fix-BoolKeys-test-on-be.patch b/pkgs/development/libraries/protobuf/fix-BoolKeys-test-on-be.patch
new file mode 100644
index 000000000000..b8eaa6e94d73
--- /dev/null
+++ b/pkgs/development/libraries/protobuf/fix-BoolKeys-test-on-be.patch
@@ -0,0 +1,32 @@
+From 02774a2aea957c552383cc6cae43076f5436d867 Mon Sep 17 00:00:00 2001
+From: Sai Sindhuri Avulamanda <sai.sindhuri.avulamanda@ibm.com>
+Date: Wed, 11 Feb 2026 11:00:05 +0530
+Subject: [PATCH] Fix BoolKeys test to use integer-to-bool cast
+
+Signed-off-by: saisindhuri91 <Sai.Sindhuri.Avulamanda@ibm.com>
+---
+ upb/hash/test.cc | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/upb/hash/test.cc b/upb/hash/test.cc
+index 546df9d71c1f0..fcb7deaa8e4bc 100644
+--- a/upb/hash/test.cc
++++ b/upb/hash/test.cc
+@@ -336,7 +336,7 @@ TEST(IntTableTest, BoolKeys) {
+   // First element.
+   EXPECT_TRUE(upb_inttable_next(&t, &key, &val, &iter));
+   bool key_bool;
+-  memcpy(&key_bool, &key, sizeof(key_bool));
++  key_bool = static_cast<bool>(key);
+   EXPECT_EQ(key_bool, false);
+   EXPECT_EQ(upb_inttable_iter_key(&t, iter), false);
+   EXPECT_EQ(val.val, true);
+@@ -345,7 +345,7 @@ TEST(IntTableTest, BoolKeys) {
+ 
+   // Second element.
+   EXPECT_TRUE(upb_inttable_next(&t, &key, &val, &iter));
+-  memcpy(&key_bool, &key, sizeof(key_bool));
++  key_bool = static_cast<bool>(key);
+   EXPECT_EQ(key_bool, true);
+   EXPECT_EQ(upb_inttable_iter_key(&t, iter), true);
+   EXPECT_EQ(val.val, false);
diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 59de3e5e7f76..3dbf28e70bea 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -83,6 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
       # entries in `linkarr_upb_AllExts` during test builds.
       # Context: https://github.com/protocolbuffers/protobuf/issues/21021
       ./fix-upb-linkarr-sentinel-init.patch
+
+      # Fix BoolKeys test on big-endian
+      # https://github.com/protocolbuffers/protobuf/pull/25862
+      ./fix-BoolKeys-test-on-be.patch
     ];
 
   postPatch =
