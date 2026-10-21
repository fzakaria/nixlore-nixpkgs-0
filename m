From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb: fix build with GCC 16
Date: Wed, 21 Oct 2026 15:02:29 +0000
Message-ID: <576882.patch.559d7a285e86@nixpkgs.nixlore.dev>
In-Reply-To: <576882@nixpkgs.nixlore.dev>
References: <576882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576882/commits/559d7a285e860d89b3a6f4158c26fa88ddd1de65
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 no longer includes <cstdint> transitively:
ClientWorkload.h:55: error: 'uint64_t' does not name a type

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../fo/foundationdb/fix-missing-cstdint.patch       | 13 +++++++++++++
 pkgs/by-name/fo/foundationdb/package.nix            |  1 +
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/fo/foundationdb/fix-missing-cstdint.patch

diff --git a/pkgs/by-name/fo/foundationdb/fix-missing-cstdint.patch b/pkgs/by-name/fo/foundationdb/fix-missing-cstdint.patch
new file mode 100644
index 000000000000..9abf985b81fb
--- /dev/null
+++ b/pkgs/by-name/fo/foundationdb/fix-missing-cstdint.patch
@@ -0,0 +1,13 @@
+ClientWorkload.h uses fixed-width integer types, so include <cstdint>
+explicitly rather than relying on transitive includes removed in GCC 16.
+
+--- a/bindings/c/foundationdb/ClientWorkload.h
++++ b/bindings/c/foundationdb/ClientWorkload.h
+@@ -21,6 +21,7 @@
+ #pragma once
+ #ifndef CLIENT_WORKLOAD_H
+ #define CLIENT_WORKLOAD_H
++#include <cstdint>
+ #include <string>
+ #include <vector>
+ #include <functional>
diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index 965cb6485735..c5d5b44a55b2 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
   patches = [
     ./disable-flowbench.patch
     ./don-t-use-static-boost-libs.patch
+    ./fix-missing-cstdint.patch
     # <https://github.com/apple/foundationdb/pull/12373>
     ./fix-toml11-4.0.patch
     # GetMsgpack: add 4+ versions of upstream
