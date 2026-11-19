From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jemalloc: fix musl build by disabling use of sbrk()
Date: Thu, 19 Nov 2026 05:19:50 +0000
Message-ID: <590228.patch.4d360362d2c2@nixpkgs.nixlore.dev>
In-Reply-To: <590228@nixpkgs.nixlore.dev>
References: <590228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590228/commits/4d360362d2c205d8a43cf290df8fd4dce7602f8b
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The positive DSS tests fail on musl because musl's sbrk() is a stub:

test_dss_primary_alloc_real_sbrk:test/unit/extent_dss.c:50: Failed assertion: (jet_extent_in_dss(ptr)) == (1) --> false != true: Expected primary DSS allocation
test_dss_primary_alloc_real_sbrk (non-reentrant): fail

Since this feature will never work, disable it. This skips the failing
test cases and fixes the test suite.
---
 pkgs/by-name/je/jemalloc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/je/jemalloc/package.nix b/pkgs/by-name/je/jemalloc/package.nix
index 353a43bbacfc..a3b6a7f3f867 100644
--- a/pkgs/by-name/je/jemalloc/package.nix
+++ b/pkgs/by-name/je/jemalloc/package.nix
@@ -82,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
   # see the comment on stripPrefix
   ++ lib.optional stripPrefix "--with-jemalloc-prefix="
   ++ lib.optional disableInitExecTls "--disable-initial-exec-tls"
+  ++ lib.optional stdenv.hostPlatform.isMusl "--disable-dss"
   # The upstream default is dependent on the builders' page size
   # https://github.com/jemalloc/jemalloc/issues/467
   # https://sources.debian.org/src/jemalloc/5.3.0-3/debian/rules/
