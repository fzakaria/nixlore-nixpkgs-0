From: "Dave Seddon" <dave.seddon.ca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] iperf2: add versionCheckHook
Date: Mon, 30 Nov 2026 04:52:20 +0000
Message-ID: <595380.patch.4b51ecee336a@nixpkgs.nixlore.dev>
In-Reply-To: <595380@nixpkgs.nixlore.dev>
References: <595380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595380/commits/4b51ecee336a365bc71b7dc1d5d70df595bd31d1
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.2)
---
 pkgs/by-name/ip/iperf2/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ip/iperf2/package.nix b/pkgs/by-name/ip/iperf2/package.nix
index bae56794c6f2..dadcbb2cd6ee 100644
--- a/pkgs/by-name/ip/iperf2/package.nix
+++ b/pkgs/by-name/ip/iperf2/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  versionCheckHook,
   pkgsCross,
 }:
 
@@ -26,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/bin/iperf2 $out/bin/iperf
   '';
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.tests = {
     cross-aarch64 = pkgsCross.aarch64-multiplatform.iperf2;
   };
