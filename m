From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/36] nix: fix withMimalloc
Date: Thu, 14 May 2026 15:42:42 +0000
Message-ID: <520129.patch.8d35362651e9@nixpkgs.nixlore.dev>
In-Reply-To: <520129@nixpkgs.nixlore.dev>
References: <520129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520129/commits/8d35362651e9c08f57cac421e31756dc2c9c79f3
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://github.com/NixOS/nixpkgs/commit/d22a182395ccfc06d84b1b13a6ea660b0aeddb47
---
 .../nix/modular/src/nix/package.nix                 | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/package-management/nix/modular/src/nix/package.nix b/pkgs/tools/package-management/nix/modular/src/nix/package.nix
index deb49c9e7b4d..737b57f9433e 100644
--- a/pkgs/tools/package-management/nix/modular/src/nix/package.nix
+++ b/pkgs/tools/package-management/nix/modular/src/nix/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   mkMesonExecutable,
+  stdenv,
 
   nix-store,
   nix-expr,
@@ -12,6 +13,11 @@
   # Configuration Options
 
   version,
+
+  # Whether to link against mimalloc for malloc override.
+  # Significantly improves evaluation performance on allocation-heavy
+  # workloads (~10-15% on large evaluations).
+  withMimalloc ? !stdenv.hostPlatform.isWindows,
 }:
 
 mkMesonExecutable (finalAttrs: {
@@ -25,10 +31,11 @@ mkMesonExecutable (finalAttrs: {
     nix-expr
     nix-main
     nix-cmd
-    mimalloc
-  ];
+  ]
+  ++ lib.optional ((lib.versionAtLeast version "2.35pre") && withMimalloc) mimalloc;
 
-  mesonFlags = [
+  mesonFlags = lib.optionals (lib.versionAtLeast version "2.35pre") [
+    (lib.mesonEnable "mimalloc" withMimalloc)
   ];
 
   meta = {
