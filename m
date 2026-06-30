From: "rcarter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iperf2: fix cross compilation
Date: Tue, 30 Jun 2026 18:56:19 +0000
Message-ID: <537148.patch.e63ad51bd622@nixpkgs.nixlore.dev>
In-Reply-To: <537148@nixpkgs.nixlore.dev>
References: <537148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537148/commits/e63ad51bd6222ea1cde4695edec4a88b54d83184
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0fa8a1100a659e873e87420663bc257357540fef)
---
 pkgs/tools/networking/iperf/2.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/tools/networking/iperf/2.nix b/pkgs/tools/networking/iperf/2.nix
index adf7d57d5249..5e8cea22dca9 100644
--- a/pkgs/tools/networking/iperf/2.nix
+++ b/pkgs/tools/networking/iperf/2.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  pkgsCross,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -15,16 +16,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--enable-fastsampling" ];
 
+  makeFlags = [ "AR:=$(AR)" ];
+
   postInstall = ''
     mv $out/bin/iperf $out/bin/iperf2
     ln -s $out/bin/iperf2 $out/bin/iperf
   '';
 
+  passthru.tests = {
+    cross-aarch64 = pkgsCross.aarch64-multiplatform.iperf2;
+  };
+
   meta = {
     homepage = "https://sourceforge.net/projects/iperf/";
     description = "Tool to measure IP bandwidth using UDP or TCP";
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
+    mainProgram = "iperf2";
     maintainers = with lib.maintainers; [ randomizedcoder ];
 
     # prioritize iperf3
