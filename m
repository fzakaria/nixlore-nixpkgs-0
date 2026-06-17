From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: 1.13.1 -> 1.13.2
Date: Wed, 17 Jun 2026 15:11:12 +0000
Message-ID: <532701.patch.9c39764facdc@nixpkgs.nixlore.dev>
In-Reply-To: <532701@nixpkgs.nixlore.dev>
References: <532701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532701/commits/9c39764facdce1cf61dac6d73bbcb09e45a48afa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/xkbcommon/libxkbcommon/compare/xkbcommon-1.13.1...xkbcommon-1.13.2

Changelog: https://github.com/xkbcommon/libxkbcommon/blob/xkbcommon-1.13.2/NEWS.md
---
 .../li/libxkbcommon_8/disable-x11com.patch    | 23 -------------------
 pkgs/by-name/li/libxkbcommon_8/package.nix    | 17 +++++++-------
 2 files changed, 9 insertions(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch

diff --git a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch b/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
deleted file mode 100644
index c0a8b7ac43af..000000000000
--- a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-On nixpkgs /tmp/.X11-unix is not compatible with Xvfb requirement and the
-test fails.
---- a/meson.build
-+++ b/meson.build
-@@ -1229,18 +1229,6 @@ if get_option('enable-x11')
-         env: test_env,
-         is_parallel : false,
-     )
--    test(
--        'x11comp',
--        executable(
--            'test-x11comp',
--            'test/x11comp.c',
--            'test/utils-text.c',
--            'test/utils-text.h',
--            dependencies: x11_xvfb_test_dep
--        ),
--        env: test_env,
--        is_parallel : false,
--    )
- endif
- if get_option('enable-xkbregistry')
-     test(
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index caed48e59c02..7c96341eb86c 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -11,6 +11,8 @@
   libxcb,
   libxml2,
   python3,
+  setxkbmap,
+  xkbcomp,
   libx11,
   # To enable the "interactive-wayland" subcommand of xkbcli. This is the
   # wayland equivalent of `xev` on X11.
@@ -24,20 +26,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxkbcommon";
-  version = "1.13.1";
+  version = "1.13.2";
 
   src = fetchFromGitHub {
     owner = "xkbcommon";
     repo = "libxkbcommon";
     tag = "xkbcommon-${finalAttrs.version}";
-    hash = "sha256-wUsxsM0xXTg7nbvFMXrrnHherOepj0YI77eferjRgJA=";
+    hash = "sha256-JdS4+HPHDUUOUq5TUX2F5DicHif8wD3cPvMocWhD4S4=";
   };
 
-  patches = [
-    # Disable one Xvfb test as it fails for permission checks.
-    ./disable-x11com.patch
-  ];
-
   outputs = [
     "out"
     "dev"
@@ -64,7 +61,11 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
   ];
-  nativeCheckInputs = [ python3 ];
+  nativeCheckInputs = [
+    python3
+    setxkbmap
+    xkbcomp
+  ];
 
   mesonFlags = [
     "-Dxkb-config-root=${xkeyboard_config}/etc/X11/xkb"
