From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] mkbootimg-osm0sis: fix cross compile
Date: Fri, 11 Sep 2026 18:46:25 +0000
Message-ID: <562365.patch.c663f023bf61@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/c663f023bf61454b3675e7dab525bde8bd1df4c1
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/mk/mkbootimg-osm0sis/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix b/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix
index 453bc35870d3..77d37fc8da3b 100644
--- a/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix
+++ b/pkgs/by-name/mk/mkbootimg-osm0sis/package.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation {
     ]
   );
 
+  makeFlags = [
+    "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
+    "CC=cc"
+  ];
+
   installPhase = ''
     runHook preInstall
     install -Dm555 {mk,unpack}bootimg -t $out/bin
