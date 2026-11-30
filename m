From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs_26: 26.13.1 -> 26.14.0
Date: Mon, 30 Nov 2026 23:38:47 +0000
Message-ID: <595853.patch.edc48a08da59@nixpkgs.nixlore.dev>
In-Reply-To: <595853@nixpkgs.nixlore.dev>
References: <595853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595853/commits/edc48a08da59570b5173d27d3348bdc6388d4b8d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4d7a7bffffe7f5d463c94cecfdf3924d71ab3172)
---
 .../web/nodejs/fix-libuv-1.53-support.patch   | 62 -------------------
 .../web/nodejs/gtest-integration-fix.patch    | 24 -------
 pkgs/development/web/nodejs/v26.nix           | 10 +--
 3 files changed, 2 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/development/web/nodejs/fix-libuv-1.53-support.patch
 delete mode 100644 pkgs/development/web/nodejs/gtest-integration-fix.patch

diff --git a/pkgs/development/web/nodejs/fix-libuv-1.53-support.patch b/pkgs/development/web/nodejs/fix-libuv-1.53-support.patch
deleted file mode 100644
index b446b11fbe81..000000000000
--- a/pkgs/development/web/nodejs/fix-libuv-1.53-support.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-Extracted from https://github.com/nodejs/node/pull/66282
-
-diff --git a/src/node_sockaddr.cc b/src/node_sockaddr.cc
-index 3f903f548e17..7c2285de32dd 100644
---- a/src/node_sockaddr.cc
-+++ b/src/node_sockaddr.cc
-@@ -1046,8 +1046,8 @@ bool SocketAddressBlockListWrap::FastCheckString(
-   // FastOneByteString is not NUL-terminated. Copy onto the stack
-   // before any other work: a GC would invalidate `address`.
-   //
--  // uv_ip6_addr only needs the address part (≤39 chars) plus an
--  // optional %zone. A zone longer than UV_IF_NAMESIZE is unknown
-+  // uv_ip6_addr only needs the address part (< INET6_ADDRSTRLEN chars)
-+  // plus an optional %zone. A zone longer than UV_IF_NAMESIZE is unknown
-   // (scope_id 0), same as omitting it. Keep that behavior when the
-   // full string does not fit so Fast API and CheckString agree.
-   constexpr size_t kMax = INET6_ADDRSTRLEN + UV_IF_NAMESIZE;
-@@ -1058,14 +1058,14 @@ bool SocketAddressBlockListWrap::FastCheckString(
-   } else if (family == AF_INET6) {
-     // uv_ip4_addr rejects %zone. Only IPv6 may drop an overlong zone
-     // (unknown zone → scope_id 0, same as uv_ip6_addr).
--    // uv_ip6_addr copies the address part into a 40-byte buffer
--    // (39 chars + NUL). A 40+ char prefix (mixed notation) is
--    // truncated and fails inet_pton — do not keep the full prefix.
-+    // uv_ip6_addr copies the address part into an INET6_ADDRSTRLEN
-+    // buffer and truncates a longer one to INET6_ADDRSTRLEN - 1 chars
-+    // before inet_pton. Do the same so both paths parse the same prefix.
-     const char* percent =
-         static_cast<const char*>(memchr(address.data, '%', address.length));
-     if (percent == nullptr) return false;
--    const size_t addr_len = static_cast<size_t>(percent - address.data);
--    if (addr_len >= 40) return false;
-+    size_t addr_len = static_cast<size_t>(percent - address.data);
-+    if (addr_len >= INET6_ADDRSTRLEN) addr_len = INET6_ADDRSTRLEN - 1;
-     memcpy(buf, address.data, addr_len);
-     buf[addr_len] = '\0';
-   } else {
-diff --git a/test/parallel/test-blocklist.js b/test/parallel/test-blocklist.js
-index b0fe4303bfb2..c548917b1c77 100644
---- a/test/parallel/test-blocklist.js
-+++ b/test/parallel/test-blocklist.js
-@@ -883,12 +883,17 @@ const util = require('util');
-   blockList.addAddress('1.1.1.1');
-   assert.strictEqual(blockList.check(`1.1.1.1%${'z'.repeat(200)}`), false);
- 
--  // Mixed-notation IPv6 is 45 chars. uv_ip6_addr truncates the
--  // address part to 39 when a zone is present, so this is a miss.
-+  // Mixed-notation IPv6 is 45 chars. uv_ip6_addr keeps up to
-+  // INET6_ADDRSTRLEN - 1 chars of the address part when a zone is
-+  // present, so this is a hit on libuv 1.53+.
-   const mixed = 'ffff:ffff:ffff:ffff:ffff:ffff:255.255.255.255';
-   blockList.addAddress(mixed, 'ipv6');
-   assert.strictEqual(blockList.check(mixed, 'ipv6'), true);
--  assert.strictEqual(blockList.check(`${mixed}%${'z'.repeat(200)}`, 'ipv6'), false);
-+  const isModernLibuv = ((versionString) => {
-+    const [major, minor] = versionString.split('.', 2).map(Number);
-+    return major >= 1 && minor >= 53;
-+  })(process.versions.uv);
-+  assert.strictEqual(blockList.check(`${mixed}%${'z'.repeat(200)}`, 'ipv6'), isModernLibuv);
- }
- 
- // check() family parameter is case-insensitive.
diff --git a/pkgs/development/web/nodejs/gtest-integration-fix.patch b/pkgs/development/web/nodejs/gtest-integration-fix.patch
deleted file mode 100644
index 7d62c96309de..000000000000
--- a/pkgs/development/web/nodejs/gtest-integration-fix.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-From https://github.com/nodejs/node/pull/66735
-
-diff --git a/configure.py b/configure.py
-index a3769ff2d87..fb742692f53 100755
---- a/configure.py
-+++ b/configure.py
-@@ -2198,7 +2198,7 @@ def configure_napi(output):
- def configure_library(lib, output, pkgname=None, libraries_key='libraries'):
-   shared_lib = 'shared_' + lib
-   output['variables']['node_' + shared_lib] = b(getattr(options, shared_lib))
--  libraries = output[libraries_key]
-+  libraries = output[libraries_key] if libraries_key in output else output['variables'][libraries_key]
- 
-   if getattr(options, shared_lib):
-     (pkg_libs, pkg_cflags, pkg_libpath, _) = pkg_config(pkgname or lib)
-@@ -2968,7 +2968,7 @@ def make_bin_override():
- configure_library('cares', output, pkgname='libcares')
- # Only cctest uses gtest; keep it out of the node binary's link line.
- output['variables']['node_shared_gtest_libraries'] = []
--configure_library('gtest', output, 'node_shared_gtest_libraries')
-+configure_library('gtest', output, libraries_key='node_shared_gtest_libraries')
- configure_library('hdr_histogram', output)
- configure_library('highway', output, pkgname='libhwy')
- configure_library('merve', output)
diff --git a/pkgs/development/web/nodejs/v26.nix b/pkgs/development/web/nodejs/v26.nix
index 28645f92e2c7..8d2e46792667 100644
--- a/pkgs/development/web/nodejs/v26.nix
+++ b/pkgs/development/web/nodejs/v26.nix
@@ -19,8 +19,8 @@ let
       [ ];
 in
 buildNodejs {
-  version = "26.13.1";
-  sha256 = "a7f6204ff63b6a2cd274d48903285abb86ed53a99070e532d4c2fd787457d9e6";
+  version = "26.14.0";
+  sha256 = "41986f2c0cca26730f1861865b4f2ef51b15abc16865f564ca20f87010aad622";
   patches =
     (lib.optional (!(stdenv.hostPlatform.emulatorAvailable buildPackages)) (fetchpatch2 {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/2f0c31bffdb59fb224387e35134a6d5e09a81d57/package/nodejs/nodejs-src/0003-include-obj-name-in-shared-intermediate.patch";
@@ -43,12 +43,6 @@ buildNodejs {
       ./use-correct-env-in-tests.patch
       ./bin-sh-node-run-v22.patch
       ./use-nix-codesign.patch
-
-      # TODO: remove once support for libuv 1.53+ has landed upstream
-      ./fix-libuv-1.53-support.patch
-
-      # TODO: remove once https://github.com/nodejs/node/pull/66735 in included in a release
-      ./gtest-integration-fix.patch
     ]
     ++ gypPatches;
 }
