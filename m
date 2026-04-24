From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] mbedtls: build with -fzero-init-padding-bits=unions
Date: Fri, 24 Apr 2026 21:33:20 +0000
Message-ID: <513189.patch.0f1815594e99@nixpkgs.nixlore.dev>
In-Reply-To: <513189@nixpkgs.nixlore.dev>
References: <513189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513189/commits/0f1815594e9984cd6961b54c7a03ec81a1f5a4e7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes a test failure that shows up for us with musl on x86_64,
but it's doing the wrong thing on all architectures and upstream
doesn't seem in a hurry to fix the test[1].  It's also not clear to me
that they have a robust way to even identify these widespread issues
to apply the workarounds, so let's err on the safe side and make the
compiler work in the way the codebase has been written to
expect.  (Upstream does not set this flag because they don't want to
rely on non-standard compiler options[2].)

Link: https://github.com/Mbed-TLS/TF-PSA-Crypto/pull/585 [1]
Link: https://github.com/Mbed-TLS/mbedtls/issues/9885#issuecomment-2736295388 [2]
(cherry picked from commit c46c3a5098abf54095b29e5ab77be1b88680c82b)
---
 pkgs/development/libraries/mbedtls/generic.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/libraries/mbedtls/generic.nix b/pkgs/development/libraries/mbedtls/generic.nix
index df19340cf0d8..2a7f436e9c67 100644
--- a/pkgs/development/libraries/mbedtls/generic.nix
+++ b/pkgs/development/libraries/mbedtls/generic.nix
@@ -54,6 +54,23 @@ stdenv.mkDerivation rec {
     # the repository and do not need to be regenerated. See:
     # https://github.com/Mbed-TLS/mbedtls/releases/tag/v3.3.0 below "Requirement changes".
     "-DGEN_FILES=off"
+  ]
+  ++ lib.optionals stdenv.cc.isGNU [
+    # mbedtls widely uses a pattern of starting unions with an
+    # unsigned int dummy member, and then initializing those unions to
+    # { 0 }.  The problem with this is that it only initializes that
+    # first union member, so in the common case where the non-dummy
+    # members are larger than the dummy member, they will only be
+    # partially initialized since GCC 15[1].  Upstream has added
+    # ad-hoc memset calls to mitigate this issue, but initializers are
+    # also still widely used.  To avoid the risk of using
+    # uninitialized memory, force the compiler to zero all bits of
+    # unions, not just the first element, until upstream has a
+    # systemic fix in place[2].
+    #
+    # [1]: https://gcc.gnu.org/gcc-15/changes.html
+    # [2]: https://github.com/Mbed-TLS/mbedtls/issues/9885
+    "-DCMAKE_C_FLAGS=-fzero-init-padding-bits=unions"
   ];
 
   doCheck = true;
