From: "Mukul Agarwal" <vcs@agarmu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-unwrapped: fix build on Darwin
Date: Tue, 14 Jul 2026 01:50:28 +0000
Message-ID: <541654.patch.1b2b790e8238@nixpkgs.nixlore.dev>
In-Reply-To: <541654@nixpkgs.nixlore.dev>
References: <541654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541654/commits/1b2b790e8238986b0a5db94908c1fcab0cc22239
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 4333d1ce35f5..6b9933e572c6 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -37,6 +37,7 @@
   libva,
   libvdpau,
   libxkbcommon,
+  llvmPackages,
   lua,
   makeBinaryWrapper,
   libgbm,
@@ -162,6 +163,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     buildPackages.darwin.sigtool
     swift
+    llvmPackages.lld
     makeBinaryWrapper
   ]
   ++ lib.optionals waylandSupport [ wayland-scanner ];
@@ -233,6 +235,9 @@ stdenv.mkDerivation (finalAttrs: {
   # ./osdep/mac/swift.h:270:9: fatal error: '.../app_bridge_objc-1.pch' file not found
   env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
     NIX_SWIFTFLAGS_COMPILE = "-disable-bridging-pch";
+    # Work around ld64's libc++ hardening issue.
+    # TODO: Remove once #536365 reaches this branch.
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
   };
 
   postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
