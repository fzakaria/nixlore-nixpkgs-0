From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert "jq: disable failing time conversion test on 32 bit"
Date: Sun, 25 Oct 2026 06:38:00 +0000
Message-ID: <578642.patch.94dfb84f1405@nixpkgs.nixlore.dev>
In-Reply-To: <578642@nixpkgs.nixlore.dev>
References: <578642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578642/commits/94dfb84f1405ea1246665a6f160d29750e8e3f93
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is no longer necessary now that we use 64-bit time.

This reverts commit c6c2299d94a49d9833d96b6804fce3f6d1cfe04b.
---
 .../jq/disable-end-of-epoch-conversion-test.patch | 15 ---------------
 pkgs/by-name/jq/jq/package.nix                    |  9 ---------
 2 files changed, 24 deletions(-)
 delete mode 100644 pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch

diff --git a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch b/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
deleted file mode 100644
index 70917b5cfd29..000000000000
--- a/pkgs/by-name/jq/jq/disable-end-of-epoch-conversion-test.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/tests/optional.test b/tests/optional.test
-index 77354cc..6cc7c12 100644
---- a/tests/optional.test
-+++ b/tests/optional.test
-@@ -1,10 +1,5 @@
- # See tests/jq.test and the jq manual for more information.
- 
--# Regression test for #3276 (fails on mingw/WIN32)
--fromdate
--"2038-01-19T03:14:08Z"
--2147483648
--
- # %e is not available on mingw/WIN32
- strftime("%A, %B %e, %Y")
- 1435677542.822351
diff --git a/pkgs/by-name/jq/jq/package.nix b/pkgs/by-name/jq/jq/package.nix
index 477079fbf954..7049cc605e6a 100644
--- a/pkgs/by-name/jq/jq/package.nix
+++ b/pkgs/by-name/jq/jq/package.nix
@@ -30,15 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.is32bit [
-    # needed because epoch conversion test here is right at the end of 32 bit integer space
-    # See also: https://github.com/jqlang/jq/blob/859a8073ee8a21f2133154eea7c2bd5e0d60837f/tests/optional.test#L15-L18
-    # "-D_TIME_BITS=64 -D_FILE_OFFSET_BITS=64" would be preferable, but breaks with dynamic linking,
-    # unless done globally in stdenv for all of 32 bit.
-    # FIXME(time32)
-    ./disable-end-of-epoch-conversion-test.patch
-  ];
-
   # https://github.com/jqlang/jq/issues/2871
   postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
     substituteInPlace Makefile.am --replace-fail "tests/mantest" "" --replace-fail "tests/optionaltest" ""
