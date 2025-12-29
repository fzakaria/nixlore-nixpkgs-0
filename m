From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocaml: avoid rebuilding the default version
Date: Mon, 29 Dec 2025 05:34:59 +0000
Message-ID: <474970.patch.d8a7cfb2deb4@nixpkgs.nixlore.dev>
In-Reply-To: <474970@nixpkgs.nixlore.dev>
References: <474970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474970/commits/d8a7cfb2deb45cbc67b6ba173052830188ee7e26
X-GitHub-Login: definfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Defining an env-var as an empty string would cause a rebuild.
---
 pkgs/development/compilers/ocaml/generic.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/ocaml/generic.nix b/pkgs/development/compilers/ocaml/generic.nix
index 491d11615c9f..f09ec3f79683 100644
--- a/pkgs/development/compilers/ocaml/generic.nix
+++ b/pkgs/development/compilers/ocaml/generic.nix
@@ -118,7 +118,9 @@ stdenv.mkDerivation (
       ++ optional noNakedPointers (flags "--disable-naked-pointers" "-no-naked-pointers");
     dontAddStaticConfigureFlags = lib.versionOlder version "4.08";
 
-    env.NIX_CFLAGS_COMPILE = optionalString (lib.versionOlder version "4.14") "-std=gnu11";
+    env = lib.optionalAttrs (lib.versionOlder version "4.14") {
+      NIX_CFLAGS_COMPILE = "-std=gnu11";
+    };
 
     # on aarch64-darwin using --host and --target causes the build to invoke
     # `aarch64-apple-darwin-clang` while using assembler. However, such binary
