From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musl: move env variables into env for structuredAttrs
Date: Thu, 19 Feb 2026 18:19:07 +0000
Message-ID: <492198.patch.0244d95c51fc@nixpkgs.nixlore.dev>
In-Reply-To: <492198@nixpkgs.nixlore.dev>
References: <492198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492198/commits/0244d95c51fc9cc07d8c738dc1364310e5b8951e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musl/package.nix | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/musl/package.nix b/pkgs/by-name/mu/musl/package.nix
index 06d79cf6aa6e..b13ea98e18b7 100644
--- a/pkgs/by-name/mu/musl/package.nix
+++ b/pkgs/by-name/mu/musl/package.nix
@@ -99,10 +99,19 @@ stdenv.mkDerivation (finalAttrs: {
     # https://git.musl-libc.org/cgit/musl/commit/?id=fde29c04adbab9d5b081bf6717b5458188647f1c
     ./stdio-skip-empty-iovec-when-buffering-is-disabled.patch
   ];
-  CFLAGS = [
-    "-fstack-protector-strong"
-  ]
-  ++ lib.optional stdenv.hostPlatform.isPower "-mlong-double-64";
+
+  env = {
+    CFLAGS = toString (
+      [
+        "-fstack-protector-strong"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isPower [
+        "-mlong-double-64"
+      ]
+    );
+
+    NIX_DONT_SET_RPATH = true;
+  };
 
   configureFlags = [
     "--enable-shared"
@@ -122,8 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
   dontAddStaticConfigureFlags = true;
   separateDebugInfo = true;
 
-  NIX_DONT_SET_RPATH = true;
-
   preBuild = ''
     ${lib.optionalString (stdenv.targetPlatform.libc == "musl" && stdenv.targetPlatform.isx86_32)
       "# the -x c flag is required since the file extension confuses gcc
