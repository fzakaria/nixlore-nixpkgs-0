From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.shufflecake: 0.5.8 -> 0.6.2
Date: Sat, 07 Nov 2026 09:09:37 +0000
Message-ID: <584341.patch.93f235c6be19@nixpkgs.nixlore.dev>
In-Reply-To: <584341@nixpkgs.nixlore.dev>
References: <584341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584341/commits/93f235c6be19e1c91e724d0c4863449f37235d5b
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelogs:

- https://codeberg.org/shufflecake/shufflecake-c/releases/tag/v0.6.0
- https://codeberg.org/shufflecake/shufflecake-c/releases/tag/v0.6.1
- https://codeberg.org/shufflecake/shufflecake-c/releases/tag/v0.6.2

The CLI executable was renamed to `sflc` in v0.6.0. A symlink with the
old name `shufflecake` is kept for compatibility (as done in upstream).

This fixes build failures on newer kernels (confirmed on v6.18 and
v7.3).
---
 pkgs/os-specific/linux/shufflecake/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index a32e61db6c63..6d72e23d4f17 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -10,13 +10,13 @@
 stdenv.mkDerivation (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}-${kernel.version}";
   pname = "shufflecake";
-  version = "0.5.8";
+  version = "0.6.2";
 
   src = fetchFromCodeberg {
     owner = "shufflecake";
     repo = "shufflecake-c";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eI5tWujUHj9S8d1aOFMuokjVWI2GGEml68cuQ6K0/C8=";
+    hash = "sha256-Hrejg+9CwTWlcRnJ0fBAsiaQoxBuOSvlC+gFEFw2rVA=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
@@ -41,8 +41,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    install -Dm444 dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
-    install -Dm555 shufflecake $bin/shufflecake
+    install -Dm444 dm-sflc/dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
+    install -Dm555 sflc/build/bin/sflc $bin/sflc
+    # v0.6 provides an alias for pre-v0.6 compatibility
+    ln -s sflc $bin/shufflecake
   '';
 
   meta = {
