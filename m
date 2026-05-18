From: =?utf-8?q?Andr=C3=A9_Lima?= <me@limwa.pt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/system/boot/kernel: write all kernelParams with structuredAttrs
Date: Mon, 18 May 2026 19:24:48 +0000
Message-ID: <521677.patch.7ce134a4a9f6@nixpkgs.nixlore.dev>
In-Reply-To: <521677@nixpkgs.nixlore.dev>
References: <521677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521677/commits/7ce134a4a9f6fed0b7ec739e56199931fcb1f931
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 7f2d388b8af3..9f05ac0ccd2e 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -410,7 +410,7 @@ in
             ln -s ${config.hardware.deviceTree.package} $out/dtbs
           ''}
 
-          echo -n "$kernelParams" > $out/kernel-params
+          echo -n "''${kernelParams[@]}" > $out/kernel-params
 
           ${optionalString config.boot.initrd.enable ''
             ln -s ${initrdPath} $out/initrd
