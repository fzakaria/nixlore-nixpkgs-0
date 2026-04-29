From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git: reduce test parallelism and disable flaky t7703
Date: Wed, 29 Apr 2026 10:25:28 +0000
Message-ID: <514701.patch.7f4300ca73f9@nixpkgs.nixlore.dev>
In-Reply-To: <514701@nixpkgs.nixlore.dev>
References: <514701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514701/commits/7f4300ca73f9aac12db78b45bb0061fa4603bba2
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installCheck phase runs prove with up to 32 jobs, under which the
test suite has become racy on staging: consecutive rebuilds of the same
derivation fail in different scripts (t3451, t4124, t4200, t7703). Lower
the cap to 16 to give the tests more headroom.

t7703-repack-geometric keeps failing across runs regardless and is
already tracked as flaky in #498789, so skip it explicitly.
---
 pkgs/by-name/gi/git/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/git/package.nix b/pkgs/by-name/gi/git/package.nix
index 847675aa27e6..d93c35934905 100644
--- a/pkgs/by-name/gi/git/package.nix
+++ b/pkgs/by-name/gi/git/package.nix
@@ -487,8 +487,8 @@ stdenv.mkDerivation (finalAttrs: {
   preInstallCheck = ''
     # Some tests break with high concurrency
     # https://github.com/NixOS/nixpkgs/pull/403237
-    if ((NIX_BUILD_CORES > 32)); then
-      NIX_BUILD_CORES=32
+    if ((NIX_BUILD_CORES > 16)); then
+      NIX_BUILD_CORES=16
     fi
 
     installCheckFlagsArray+=(
@@ -537,6 +537,8 @@ stdenv.mkDerivation (finalAttrs: {
     disable_test t4122-apply-symlink-inside
     disable_test t7513-interpret-trailers
     disable_test t2200-add-update
+    # https://github.com/NixOS/nixpkgs/issues/498789
+    disable_test t7703-repack-geometric
 
     # Fails reproducibly on ZFS on Linux with formD normalization
     disable_test t0021-conversion
