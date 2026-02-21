From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Dele=C5=84kec?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeswitch: revert moving CXXFLAGS into env for structuredAttrs
Date: Sat, 21 Feb 2026 08:20:22 +0000
Message-ID: <492697.patch.fae05a463c55@nixpkgs.nixlore.dev>
In-Reply-To: <492697@nixpkgs.nixlore.dev>
References: <492697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492697/commits/fae05a463c55718d4b234165cc117396956d7e12
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused a build failure that the CXXFLAGS value was supposed to
address.

This reverts commit bf9bd3c0fdf044fc2dfad87fa45ff4f686eb3308.
---
 pkgs/by-name/fr/freeswitch/package.nix | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fr/freeswitch/package.nix b/pkgs/by-name/fr/freeswitch/package.nix
index c80de735f401..1b43feeca048 100644
--- a/pkgs/by-name/fr/freeswitch/package.nix
+++ b/pkgs/by-name/fr/freeswitch/package.nix
@@ -159,19 +159,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  env = {
-    NIX_CFLAGS_COMPILE = toString [
-      "-Wno-error"
-      # https://github.com/signalwire/freeswitch/issues/2495
-      "-Wno-incompatible-pointer-types"
-    ];
-
-    # Using c++14 because of build error
-    # gsm_at.h:94:32: error: ISO C++17 does not allow dynamic exception specifications
-    CXXFLAGS = "-std=c++14";
-
-    CFLAGS = "-D_ANSI_SOURCE";
-  };
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-Wno-error"
+    # https://github.com/signalwire/freeswitch/issues/2495
+    "-Wno-incompatible-pointer-types"
+  ];
+
+  # Using c++14 because of build error
+  # gsm_at.h:94:32: error: ISO C++17 does not allow dynamic exception specifications
+  CXXFLAGS = "-std=c++14";
+
+  CFLAGS = "-D_ANSI_SOURCE";
 
   hardeningDisable = [ "format" ];
 
