From: "Scott McKendry" <me@scottmckendry.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twingate: 2026.160.6555 -> 2026.239.6882
Date: Sun, 18 Oct 2026 02:03:25 +0000
Message-ID: <575463.patch.cb8039cc6f54@nixpkgs.nixlore.dev>
In-Reply-To: <575463@nixpkgs.nixlore.dev>
References: <575463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575463/commits/cb8039cc6f546e288237f5e416260c5db6782939
X-GitHub-Login: scottmckendry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.twingate.com/changelog/clients

2026.188 renamed the `twingate` CLI to `twingate-classic`; link the old
name back so the NixOS module and its test keep working. Also add the
standard preInstall/postInstall hooks to installPhase.
---
 pkgs/by-name/tw/twingate/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tw/twingate/package.nix b/pkgs/by-name/tw/twingate/package.nix
index 33f292df0e81..64c9159b1591 100644
--- a/pkgs/by-name/tw/twingate/package.nix
+++ b/pkgs/by-name/tw/twingate/package.nix
@@ -13,16 +13,16 @@
 }:
 
 let
-  version = "2026.160.6555";
+  version = "2026.239.6882";
 
   sources = {
     x86_64-linux = {
       url = "https://binaries.twingate.com/client/linux/DEB/x86_64/${version}/twingate-amd64.deb";
-      hash = "sha256-Sk2pALZtcraNpca6wkDiPCvWgU0hYlSeiwwszfZeKeM=";
+      hash = "sha256-BLPXDW21LeidOAbwuTd+LrZo/hF3Zp6F56F015CXPm4=";
     };
     aarch64-linux = {
       url = "https://binaries.twingate.com/client/linux/DEB/aarch64/${version}/twingate-arm64.deb";
-      hash = "sha256-rK6bSSdkCNWHpOpojHn+CtZejiy6jarCb34aumBbmbs=";
+      hash = "sha256-EdCxpsTw1H2MS6tk++xKs66m/fXzP2wNGcv6PP/9G8I=";
     };
   };
 in
@@ -54,12 +54,19 @@ stdenv.mkDerivation {
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir $out
     mv etc $out/
     mv usr/bin $out/bin
     mv usr/sbin/* $out/bin
     mv usr/lib $out/lib
     mv usr/share $out/share
+
+    # 2026.188 renamed the CLI to `twingate-classic`
+    ln -s twingate-classic $out/bin/twingate
+
+    runHook postInstall
   '';
 
   passthru.tests = { inherit (nixosTests) twingate; };
