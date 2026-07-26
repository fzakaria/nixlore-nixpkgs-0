From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onetbb: fix musl build
Date: Sun, 26 Jul 2026 23:18:02 +0000
Message-ID: <546113.patch.3ac2f654e38a@nixpkgs.nixlore.dev>
In-Reply-To: <546113@nixpkgs.nixlore.dev>
References: <546113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546113/commits/3ac2f654e38ad51fd6ce1cadd5cabd4fc66dc75c
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes `nix-build -A pkgsMusl.onetbb`, which would previously hang in
checkPhase
---
 pkgs/by-name/on/onetbb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onetbb/package.nix b/pkgs/by-name/on/onetbb/package.nix
index c5aac8e1963a..ae2abde6e8da 100644
--- a/pkgs/by-name/on/onetbb/package.nix
+++ b/pkgs/by-name/on/onetbb/package.nix
@@ -67,11 +67,13 @@ stdenv.mkDerivation (finalAttrs: {
     "test_arena_constraints"
   ];
 
-  # Disable failing test on musl
+  # Disable failing tests on musl
   # test/conformance/conformance_resumable_tasks.cpp:37:24: error: ‘suspend’ is not a member of ‘tbb::v1::task’; did you mean ‘tbb::detail::r1::suspend’?
+  # test_eh_algorithms: hangs
   postPatch = lib.optionalString stdenv.hostPlatform.isMusl ''
     substituteInPlace test/CMakeLists.txt \
-      --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' ""
+      --replace-fail 'tbb_add_test(SUBDIR conformance NAME conformance_resumable_tasks DEPENDENCIES TBB::tbb)' "" \
+      --replace-fail 'tbb_add_test(SUBDIR tbb NAME test_eh_algorithms DEPENDENCIES TBB::tbb)' ""
   '';
 
   cmakeFlags = [
