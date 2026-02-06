From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: 1.11.0 -> 1.13.1
Date: Fri, 06 Feb 2026 16:49:49 +0000
Message-ID: <487689.patch.fff2daea4891@nixpkgs.nixlore.dev>
In-Reply-To: <487689@nixpkgs.nixlore.dev>
References: <487689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487689/commits/fff2daea4891d20ef28d5cb4556f4e2766faa267
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch | 10 ++++++++--
 pkgs/by-name/li/libxkbcommon_8/package.nix          |  4 ++--
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch b/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
index b962ade00a4e..c0a8b7ac43af 100644
--- a/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
+++ b/pkgs/by-name/li/libxkbcommon_8/disable-x11com.patch
@@ -2,13 +2,19 @@ On nixpkgs /tmp/.X11-unix is not compatible with Xvfb requirement and the
 test fails.
 --- a/meson.build
 +++ b/meson.build
-@@ -775,12 +775,6 @@ if get_option('enable-x11')
+@@ -1229,18 +1229,6 @@ if get_option('enable-x11')
          env: test_env,
          is_parallel : false,
      )
 -    test(
 -        'x11comp',
--        executable('test-x11comp', 'test/x11comp.c', dependencies: x11_xvfb_test_dep),
+-        executable(
+-            'test-x11comp',
+-            'test/x11comp.c',
+-            'test/utils-text.c',
+-            'test/utils-text.h',
+-            dependencies: x11_xvfb_test_dep
+-        ),
 -        env: test_env,
 -        is_parallel : false,
 -    )
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 99accf6f6af6..bcb1ad7bf2d0 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxkbcommon";
-  version = "1.11.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "xkbcommon";
     repo = "libxkbcommon";
     tag = "xkbcommon-${finalAttrs.version}";
-    hash = "sha256-IV1dgGM8z44OQCQYQ5PiUUw/zAvG5IIxiBywYVw2ius=";
+    hash = "sha256-wUsxsM0xXTg7nbvFMXrrnHherOepj0YI77eferjRgJA=";
   };
 
   patches = [
