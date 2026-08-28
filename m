From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 48/82] ipv6calc: fix build w/ glibc-2.44
Date: Fri, 28 Aug 2026 17:11:30 +0000
Message-ID: <557451.patch.d288e330d600@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/d288e330d60018adb088a106009d4418d84e64ba
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failing Hydra build: https://hydra.nixos.org/build/344160376
---
 pkgs/by-name/ip/ipv6calc/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ip/ipv6calc/package.nix b/pkgs/by-name/ip/ipv6calc/package.nix
index fa460738f960..533ca9257a5d 100644
--- a/pkgs/by-name/ip/ipv6calc/package.nix
+++ b/pkgs/by-name/ip/ipv6calc/package.nix
@@ -6,6 +6,7 @@
   ip2location-c,
   openssl,
   perl,
+  fetchpatch,
   libmaxminddb ? null,
   geolite-legacy ? null,
 }:
@@ -30,6 +31,14 @@ stdenv.mkDerivation (finalAttrs: {
     perl
   ];
 
+  patches = [
+    # fix build w/ glibc-2.44
+    (fetchpatch {
+      url = "https://github.com/pbiering/ipv6calc/commit/9b6aebd3690d93b6c2f9efa9346ec72540b1a718.patch";
+      hash = "sha256-Y/XBMWdG2/Pfr/vZ2+RGYGj2JS3mWJwQGkXnKvXHArg=";
+    })
+  ];
+
   postPatch = ''
     patchShebangs *.sh */*.sh
     for i in {,databases/}lib/Makefile.in; do
