From: "Konstantin Bogdanov" <konstantin@clickhouse.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] clickhouse: 26.8.7.19-lts -> 26.10.4.207-stable
Date: Mon, 16 Nov 2026 16:06:28 +0000
Message-ID: <589078.patch.db7949a8cdaa@nixpkgs.nixlore.dev>
In-Reply-To: <589078@nixpkgs.nixlore.dev>
References: <589078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589078/commits/db7949a8cdaa539facadeedf5a5b74a7787344e1
X-GitHub-Login: thevar1able
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-116366.
https://clickhouse.com/docs/whats-new/security-changelog#cve-2026-116366
---
 pkgs/by-name/cl/clickhouse/generic.nix | 14 ++++++++++++--
 pkgs/by-name/cl/clickhouse/package.nix |  6 +++---
 2 files changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cl/clickhouse/generic.nix b/pkgs/by-name/cl/clickhouse/generic.nix
index 16d02095e5bb..9f83d3d3cc8e 100644
--- a/pkgs/by-name/cl/clickhouse/generic.nix
+++ b/pkgs/by-name/cl/clickhouse/generic.nix
@@ -131,9 +131,19 @@ llvmStdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs src/ utils/
 
-    substituteInPlace contrib/liburing-cmake/CMakeLists.txt \
-      --replace-fail "set (LIBURING_CONFIG_HAS_OPEN_HOW        FALSE)" "set (LIBURING_CONFIG_HAS_OPEN_HOW        TRUE)"
   ''
+  + (
+    if lib.versionOlder version "26.10" then
+      ''
+        substituteInPlace contrib/liburing-cmake/CMakeLists.txt \
+          --replace-fail "set (LIBURING_CONFIG_HAS_OPEN_HOW        FALSE)" "set (LIBURING_CONFIG_HAS_OPEN_HOW        TRUE)"
+      ''
+    else
+      ''
+        substituteInPlace contrib/liburing-cmake/CMakeLists.txt \
+          --replace-fail "set (LIBURING_CONFIG_HAS_OPEN_HOW    FALSE)" "set (LIBURING_CONFIG_HAS_OPEN_HOW    TRUE)"
+      ''
+  )
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace cmake/tools.cmake \
       --replace-fail 'gfind' 'find' \
diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
index 0e317994f392..11528ea483ca 100644
--- a/pkgs/by-name/cl/clickhouse/package.nix
+++ b/pkgs/by-name/cl/clickhouse/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "26.8.7.19-lts";
-  rev = "f29d27def7ee0adb10e7e2fff080ba204054dd4b";
-  hash = "sha256-IsMRloPsdFoDMmOh6lxFdvxEbuXV5XSU48kWFG5Sp/o=";
+  version = "26.10.4.207-stable";
+  rev = "6b3d0460156cbe0bc106c65383848baa7c9e2f43";
+  hash = "sha256-QpxanrVn32FJNJZBOI8L4tn+XfKNxLv5DZPSvkGC1io=";
   lts = false;
 }
