From: "Nathan Henrie" <nate@n8henrie.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evcxr: fix runtime breakage due to mold
Date: Sat, 13 Dec 2025 19:59:35 +0000
Message-ID: <470534.patch.f5bb1621b69b@nixpkgs.nixlore.dev>
In-Reply-To: <470534@nixpkgs.nixlore.dev>
References: <470534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470534/commits/f5bb1621b69ba2fa6299844af3a86ec28064babe
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mold` is used by upstream, but it is not required for evcxr to build or run, and in this case is responsible for breakage.

Fixes https://github.com/NixOS/nixpkgs/issues/470532
---
 pkgs/by-name/ev/evcxr/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ev/evcxr/package.nix b/pkgs/by-name/ev/evcxr/package.nix
index 6b6c235dfadc..ccab9b8ef14f 100644
--- a/pkgs/by-name/ev/evcxr/package.nix
+++ b/pkgs/by-name/ev/evcxr/package.nix
@@ -9,12 +9,8 @@
   libiconv,
   cargo,
   gcc,
-  mold,
   rustc,
   nix-update-script,
-
-  # On non-darwin, `mold` is the default linker, but it's broken on Darwin.
-  withMold ? with stdenv.hostPlatform; isUnix && !isDarwin,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -69,14 +65,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       wrap = exe: ''
         wrapProgram $out/bin/${exe} \
           --prefix PATH : ${
-            lib.makeBinPath (
-              [
-                cargo
-                gcc
-                rustc
-              ]
-              ++ lib.optional withMold mold
-            )
+            lib.makeBinPath [
+              cargo
+              gcc
+              rustc
+            ]
           } \
           --set-default RUST_SRC_PATH "$RUST_SRC_PATH"
       '';
