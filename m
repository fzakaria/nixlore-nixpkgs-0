From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libopenglrecorder: fix build against cmake 4
Date: Tue, 07 Oct 2025 04:15:06 +0000
Message-ID: <449352.patch.339e21ce779f@nixpkgs.nixlore.dev>
In-Reply-To: <449352@nixpkgs.nixlore.dev>
References: <449352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449352/commits/339e21ce779f46b412ba4fe7d38f0776ef1af035
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libopenglrecorder/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/li/libopenglrecorder/package.nix b/pkgs/by-name/li/libopenglrecorder/package.nix
index cf9cd8cd224e..125d5e08ed52 100644
--- a/pkgs/by-name/li/libopenglrecorder/package.nix
+++ b/pkgs/by-name/li/libopenglrecorder/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   pkg-config,
   libjpeg,
@@ -23,6 +24,15 @@ stdenv.mkDerivation {
     sha256 = "13s2d7qs8z4w0gb3hx03n97xmwl07d4s473m4gw90qcvmz217kiz";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/Benau/libopenglrecorder/pull/14
+      name = "support building against cmake 4";
+      url = "https://github.com/Benau/libopenglrecorder/commit/6101627e9952ec1a835dad38475f281878526052.patch?full_index=1";
+      hash = "sha256-EJIXiTPKLxwStHqQeWqjpv/9olqKOMse5lzCp/j0zJM=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     pkg-config
