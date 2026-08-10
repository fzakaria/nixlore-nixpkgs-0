From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fwupd: fix loongarch64-linux build
Date: Mon, 10 Aug 2026 21:04:53 +0000
Message-ID: <551271.patch.349ecf5e9684@nixpkgs.nixlore.dev>
In-Reply-To: <551271@nixpkgs.nixlore.dev>
References: <551271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551271/commits/349ecf5e968479a9fb3ced78a5e9802ae880cc51
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fw/fwupd/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fw/fwupd/package.nix b/pkgs/by-name/fw/fwupd/package.nix
index 734a4f07e844..0e1e0f0bd8e0 100644
--- a/pkgs/by-name/fw/fwupd/package.nix
+++ b/pkgs/by-name/fw/fwupd/package.nix
@@ -75,6 +75,7 @@
   nix-update-script,
 
   enablePassim ? false,
+  enableValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind,
 }:
 
 let
@@ -222,8 +223,10 @@ stdenv.mkDerivation (finalAttrs: {
     readline
     sqlite
     tpm2-tss
-    valgrind
     xz # for liblzma
+  ]
+  ++ lib.optionals enableValgrind [
+    valgrind
   ];
 
   mesonFlags = [
@@ -250,6 +253,9 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (!enablePassim) [
     (lib.mesonEnable "passim" false)
+  ]
+  ++ lib.optionals (!enableValgrind) [
+    (lib.mesonEnable "valgrind" false)
   ];
 
   # TODO: wrapGAppsHook3 wraps efi capsule even though it is not ELF
