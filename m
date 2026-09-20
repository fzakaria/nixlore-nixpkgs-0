From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: mark as broken on aarch64-linux (last successful Hydra build 2024)
Date: Sun, 20 Sep 2026 13:42:16 +0000
Message-ID: <565239.patch.5137205d361b@nixpkgs.nixlore.dev>
In-Reply-To: <565239@nixpkgs.nixlore.dev>
References: <565239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565239/commits/5137205d361b9066bea48b0f80af1a3e0fe84202
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rappel/package.nix             | 2 ++
 pkgs/by-name/xs/xsnow/package.nix              | 5 +++--
 pkgs/development/misc/msp430/mspds/default.nix | 5 +++--
 3 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/rappel/package.nix b/pkgs/by-name/ra/rappel/package.nix
index 752de57d93ef..53669154ddb9 100644
--- a/pkgs/by-name/ra/rappel/package.nix
+++ b/pkgs/by-name/ra/rappel/package.nix
@@ -32,6 +32,8 @@ stdenv.mkDerivation {
   '';
 
   meta = {
+    # last successful hydra build on aarch64-linux was in 2024
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
     homepage = "https://github.com/yrp604/rappel";
     description = "Pretty janky assembly REPL";
     mainProgram = "rappel";
diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index 6f7518c2eb67..350d400acbe1 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -42,8 +42,9 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   meta = {
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
+    # last successful hydra build on darwin and aarch64-linux were in 2024
+    broken =
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "X-windows application that will let it snow on the root, in between and on windows";
     mainProgram = "xsnow";
     homepage = "https://ratrabbit.nl/ratrabbit/xsnow/";
diff --git a/pkgs/development/misc/msp430/mspds/default.nix b/pkgs/development/misc/msp430/mspds/default.nix
index e6630aa464d0..3d87128b1cbb 100644
--- a/pkgs/development/misc/msp430/mspds/default.nix
+++ b/pkgs/development/misc/msp430/mspds/default.nix
@@ -66,8 +66,9 @@ stdenv.mkDerivation {
   ++ lib.optional stdenv.hostPlatform.isLinux libusb1;
 
   meta = {
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
+    # last successful hydra build on darwin and aarch64-linux were in 2024
+    broken =
+      stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "TI MSP430 FET debug driver";
     homepage = "https://www.ti.com/tool/MSPDS";
     license = lib.licenses.bsd3;
