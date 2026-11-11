From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loudmouth: fix build on darwin
Date: Wed, 11 Nov 2026 19:54:40 +0000
Message-ID: <586884.patch.c68492645a7b@nixpkgs.nixlore.dev>
In-Reply-To: <586884@nixpkgs.nixlore.dev>
References: <586884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586884/commits/c68492645a7be9980dbb77debdbf8028afd330d6
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-Wno-error=discarded-qualifiers is a gcc-only option. clang rejects it
as an unknown warning option, which is fatal due to the -Werror set by
the build system. Only pass it when building with gcc.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/lo/loudmouth/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/lo/loudmouth/package.nix b/pkgs/by-name/lo/loudmouth/package.nix
index a64d6e61f16a..0e5f1285eaac 100644
--- a/pkgs/by-name/lo/loudmouth/package.nix
+++ b/pkgs/by-name/lo/loudmouth/package.nix
@@ -20,10 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [ "--with-ssl=openssl" ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-Wno-error=deprecated-declarations"
-    "-Wno-error=discarded-qualifiers"
-  ];
+  env.NIX_CFLAGS_COMPILE = toString (
+    [ "-Wno-error=deprecated-declarations" ]
+    ++ lib.optionals stdenv.cc.isGNU [ "-Wno-error=discarded-qualifiers" ]
+  );
 
   propagatedBuildInputs = [
     openssl
