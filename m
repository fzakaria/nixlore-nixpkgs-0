From: "yvt" <i@yvt.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.shufflecake: install kernel module using kbuild
Date: Sun, 15 Nov 2026 10:02:58 +0000
Message-ID: <588530.patch.aee1b82cbee1@nixpkgs.nixlore.dev>
In-Reply-To: <588530@nixpkgs.nixlore.dev>
References: <588530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588530/commits/aee1b82cbee10eee3285a7588ef72cca597d8eab
X-GitHub-Login: yvt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the `modules_install` target from kbuild, rather than a manual
`install`, to copy the compiled kernel module into `$out`.

`makeFlags` must be propagated here because it provides `cmd_sign`,
which is necessary to emit `dm-sflc.ko.cer`. Without it,
`aggregateModules` would fail.
---
 pkgs/os-specific/linux/shufflecake/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index 6d72e23d4f17..cf2649f0dd8f 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -41,7 +41,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
-    install -Dm444 dm-sflc/dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
+    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
+      M=$PWD/dm-sflc \
+      INSTALL_MOD_PATH=$out \
+      $makeFlags \
+      modules_install
+
     install -Dm555 sflc/build/bin/sflc $bin/sflc
     # v0.6 provides an alias for pre-v0.6 compatibility
     ln -s sflc $bin/shufflecake
