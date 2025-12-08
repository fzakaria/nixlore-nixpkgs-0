From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dsniff: fix build
Date: Mon, 08 Dec 2025 05:22:59 +0000
Message-ID: <468876.patch.41e32d68e0bc@nixpkgs.nixlore.dev>
In-Reply-To: <468876@nixpkgs.nixlore.dev>
References: <468876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468876/commits/41e32d68e0bc0fc998dc074b59ee81003aa1b441
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libnet was split into multiple outputs
---
 pkgs/by-name/ds/dsniff/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ds/dsniff/package.nix b/pkgs/by-name/ds/dsniff/package.nix
index a37d81216eaf..3a5f373b14d6 100644
--- a/pkgs/by-name/ds/dsniff/package.nix
+++ b/pkgs/by-name/ds/dsniff/package.nix
@@ -53,9 +53,13 @@ let
       done
     '';
   };
+  libnet' = libnet.overrideAttrs { dontDisableStatic = true; };
   net = symlinkJoin {
-    inherit (libnet) name;
-    paths = [ (libnet.overrideAttrs { dontDisableStatic = true; }) ];
+    inherit (libnet') name;
+    paths = [
+      (lib.getLib libnet')
+      (lib.getDev libnet')
+    ];
     postBuild = ''
       # prevent dynamic linking, now that we have a static library
       rm $out/lib/*.so*
