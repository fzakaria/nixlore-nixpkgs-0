From: "Jon Hermansen" <jon@jh86.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffi: link tsan tests with pthread library on FreeBSD
Date: Fri, 31 Oct 2025 22:29:20 +0000
Message-ID: <457372.patch.41eea142fa8b@nixpkgs.nixlore.dev>
In-Reply-To: <457372@nixpkgs.nixlore.dev>
References: <457372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457372/commits/41eea142fa8b8b1a3dcda30428b6ff8b4f951d55
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libffi/default.nix |  3 +++
 .../libffi/freebsd-tsan-pthread.patch         | 24 +++++++++++++++++++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/libraries/libffi/freebsd-tsan-pthread.patch

diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 02f93a256c54..dbabceb5230f 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   # cgit) that are needed here should be included directly in Nixpkgs as
   # files.
   patches = [
+    # Threading tests need to be linked against pthread
+    # See: https://github.com/libffi/libffi/pull/944
+    ./freebsd-tsan-pthread.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/development/libraries/libffi/freebsd-tsan-pthread.patch b/pkgs/development/libraries/libffi/freebsd-tsan-pthread.patch
new file mode 100644
index 000000000000..05c278bdbc83
--- /dev/null
+++ b/pkgs/development/libraries/libffi/freebsd-tsan-pthread.patch
@@ -0,0 +1,24 @@
+From e52a0790a9b80492cba2907c27d0a9e4248b6608 Mon Sep 17 00:00:00 2001
+From: Jon Hermansen <jon@jh86.org>
+Date: Tue, 28 Oct 2025 18:02:39 -0400
+Subject: [PATCH] fix tsan tests on FreeBSD by linking to pthread
+
+---
+ testsuite/lib/libffi.exp | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/testsuite/lib/libffi.exp b/testsuite/lib/libffi.exp
+index 81eff7752..308db6f8d 100644
+--- a/testsuite/lib/libffi.exp
++++ b/testsuite/lib/libffi.exp
+@@ -407,6 +407,10 @@ proc libffi_target_compile { source dest type options } {
+             lappend options "libs= -lpthread"
+         }
+ 
++        if { [string match "*-*-freebsd*" $target_triplet] } {
++            lappend options "libs= -lpthread"
++        }
++
+         lappend options "libs= -lffi"
+ 
+         if { [string match "aarch64*-*-linux*" $target_triplet] } {
