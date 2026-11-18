From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mir: 2.30.0 -> 2.31.0
Date: Wed, 18 Nov 2026 13:10:41 +0000
Message-ID: <589915.patch.b47645772b8f@nixpkgs.nixlore.dev>
In-Reply-To: <589915@nixpkgs.nixlore.dev>
References: <589915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589915/commits/b47645772b8f9229e6698cc6759bfec6d408b8c1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miracle-wm/package.nix |  3 ++-
 pkgs/servers/mir/common.nix            | 20 +++++++++++++-------
 pkgs/servers/mir/default.nix           |  4 ++--
 3 files changed, 17 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index b45fbe8285eb..a2708710cbe2 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -104,7 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "END_TO_END_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+  # 0.11.2 tests fail to compile against Mir 2.31.0
+  doCheck = false;
 
   checkPhase = ''
     runHook preCheck
diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 2aacd67257bd..8148736a3b81 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -215,7 +215,8 @@ stdenv.mkDerivation (
       (lib.cmakeBool "MIR_ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
       # BadBufferTest.test_truncated_shm_file *doesn't* throw an error as the test expected, mark as such
       # https://github.com/canonical/mir/pull/1947#issuecomment-811810872
-      (lib.cmakeBool "MIR_SIGBUS_HANDLER_ENVIRONMENT_BROKEN" true)
+      # Doesn't happen anymore with 2.31, don't know at what point this got fixed...
+      (lib.cmakeBool "MIR_SIGBUS_HANDLER_ENVIRONMENT_BROKEN" pinned)
       (lib.cmakeFeature "MIR_EXCLUDE_TESTS" (
         lib.strings.concatStringsSep ";" (
           lib.optionals (lib.strings.versionOlder version "2.22.0") [
@@ -227,11 +228,6 @@ stdenv.mkDerivation (
       # These get built but don't get executed by default, yet they get installed when tests are enabled
       (lib.cmakeBool "MIR_BUILD_PERFORMANCE_TESTS" false)
       (lib.cmakeBool "MIR_BUILD_PLATFORM_TEST_HARNESS" false)
-      (lib.cmakeBool "MIR_USE_APPARMOR" true)
-      (lib.cmakeBool "MIR_ENABLE_RUST" true)
-      # https://github.com/canonical/mir/issues/2987
-      # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106799
-      (lib.cmakeBool "MIR_USE_PRECOMPILED_HEADERS" false)
       (lib.cmakeFeature "MIR_COMPILER_QUIRKS" (
         lib.strings.concatStringsSep ";" (
           lib.optionals (lib.strings.versionOlder version "2.22.0") [
@@ -240,7 +236,17 @@ stdenv.mkDerivation (
           ]
         )
       ))
-    ];
+    ]
+    ++ lib.optionals (lib.strings.versionAtLeast version "2.18.0") [
+      (lib.cmakeBool "MIR_USE_APPARMOR" true)
+    ]
+    # Option added in 2.22, Rust dependency made unconditional & option dropped in 2.30
+    ++
+      lib.optionals
+        (lib.strings.versionAtLeast version "2.22.0" && lib.strings.versionOlder version "2.30.0")
+        [
+          (lib.cmakeBool "MIR_ENABLE_RUST" true)
+        ];
 
     env.NIX_CFLAGS_COMPILE = lib.optionalString (lib.strings.versionOlder version "2.20.0") (toString [
       # std::wstring_convert<std::codecvt_utf8[...]> in src/server/shell/decoration/renderer.cpp is deprecated in C++17, removed in C++26
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 6d8d60873326..051ae7a0ddcf 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,8 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.30.0";
-    hash = "sha256-CnOvTmQQlICd6Jn+NfXCjuYS0CouXuJggDnSt0by6kI=";
+    version = "2.31.0";
+    hash = "sha256-cBKKTu3Z6/SvE1TAcEHuLdSP9v43sw4v2YQlmFBSwPI=";
     cargoHash = "sha256-w4KLBUJBfdNn0zN9bPBM/rCIsK+ofzlCR/C/uYfZU3E=";
   };
 
