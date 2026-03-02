From: "Tiago Ferreira" <me@tiferrei.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colima: add krunkit to PATH on aarch64-darwin
Date: Mon, 02 Mar 2026 23:10:47 +0000
Message-ID: <496002.patch.83fb7bff591a@nixpkgs.nixlore.dev>
In-Reply-To: <496002@nixpkgs.nixlore.dev>
References: <496002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496002/commits/83fb7bff591a864445f6df0a793e230086c66dc6
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enables `colima start --vm-type krunkit` to work out of the box
on Apple Silicon by conditionally including krunkit in the wrapper
PATH when available on the host platform.
---
 pkgs/by-name/co/colima/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index 45e4eb62a74f..c03ab54dd7df 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -5,6 +5,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  krunkit,
   lima-full,
   makeWrapper,
   procps,
@@ -60,11 +61,14 @@ buildGoModule (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/colima \
       --prefix PATH : ${
-        lib.makeBinPath [
-          # Suppress warning on `colima start`: https://github.com/abiosoft/colima/issues/1333
-          lima-full
-          qemu
-        ]
+        lib.makeBinPath (
+          [
+            # Suppress warning on `colima start`: https://github.com/abiosoft/colima/issues/1333
+            lima-full
+            qemu
+          ]
+          ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform krunkit) krunkit
+        )
       }
 
     installShellCompletion --cmd colima \
