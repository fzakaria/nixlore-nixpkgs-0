From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] documenso: fix build
Date: Mon, 09 Nov 2026 02:58:50 +0000
Message-ID: <585239.patch.9407c645937d@nixpkgs.nixlore.dev>
In-Reply-To: <585239@nixpkgs.nixlore.dev>
References: <585239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585239/commits/9407c645937de74e5614e9b260234abe9701400b
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

prisma-engines_6 now links libquery_engine.node against system sqlite,
so autoPatchelf needs sqlite in buildInputs to resolve libsqlite3.so.
---
 pkgs/by-name/do/documenso/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index c6395e060fb0..8b9b3bfba22d 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -18,6 +18,7 @@
   pango,
   bash,
   openssl,
+  sqlite,
 }:
 
 let
@@ -73,6 +74,8 @@ buildNpmPackage (finalAttrs: {
     pixman
     cairo
     pango
+    # libquery_engine.node links against system sqlite
+    sqlite
     stdenv.cc.cc.lib
     vips
   ];
