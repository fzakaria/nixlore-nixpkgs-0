From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: revert rebuild avoidance to fix lix rec-set-dynamic-attrs
Date: Wed, 14 Oct 2026 17:41:20 +0000
Message-ID: <574077.patch.226d17524adf@nixpkgs.nixlore.dev>
In-Reply-To: <574077@nixpkgs.nixlore.dev>
References: <574077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574077/commits/226d17524adf8729df13c7bc81f842d11d56560c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

55495fcd009908af05262ecdb32e6f1bf03ee29e cherry-picked a change which
used dynamic attributes in a `rec` attrset, which is warned on/banned by
lix. this issue does not occur on `master` because `sqlite` was already
migrated from `rec` to `finalAttrs` there. however, we have an even
simpler fix: that commit was only written that way as rebuild avoidance
for a66e91bfe80ca283699cc40cffb9943395cdeb81. since we're sending this
to staging-26.05, let's just go back to the original version which
does cause a ton of rebuilds; the cycle hasn't started yet so it doesn't
cost anything.

note: the actual cause for this commit to be made originally was
0dc32d7e3b67ba09ad5f12996cccc2f664f23235, but that was never backported
to stable, so this doesn't actually fix any failures on 26.05. but
there's no harm in making tests pass properly on musl, i suppose.
---
 pkgs/development/libraries/sqlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 925042fd892b..93afef7c99d7 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
   # capi3c.test is a copy of capi3.test, but upstream only disabled the
   # intentional use-after-free cases in the original. They segfault with
   # allocators that return freed memory to the OS eagerly, such as musl's.
-  ${if stdenv.hostPlatform.isMusl then "postPatch" else null} = ''
+  postPatch = ''
     substituteInPlace test/capi3c.test \
       --replace-fail \
         'if {[clang_sanitize_address]==0} {' \
@@ -209,7 +209,7 @@ stdenv.mkDerivation rec {
   checkTarget = lib.optionalString stdenv.hostPlatform.isStatic "fuzztest sourcetest";
   # Neither GCC's libsanitizer nor compiler-rt's sanitizers are built for
   # musl, so the fuzzcheck-asan and fuzzcheck-ubsan programs cannot be linked.
-  ${if stdenv.hostPlatform.isMusl then "checkFlags" else null} = [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
+  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [ "TSTRNNR_OPTS=~fuzzcheck-%san" ];
 
   passthru = {
     tests = {
