From: "Cryolitia PukNgae" <cryolitia@mercallure.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/kernel: only link initrd when enabled
Date: Thu, 07 May 2026 20:26:35 +0000
Message-ID: <517803.patch.a9803c7378bf@nixpkgs.nixlore.dev>
In-Reply-To: <517803@nixpkgs.nixlore.dev>
References: <517803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517803/commits/a9803c7378bf4fc4917931d6f1c988306c473f3c
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoid creating the initrd symlink for configurations with
boot.initrd.enable = false.
---
 nixos/modules/system/boot/kernel.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 9a3138ff37eb..7f2d388b8af3 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -412,7 +412,9 @@ in
 
           echo -n "$kernelParams" > $out/kernel-params
 
-          ln -s ${initrdPath} $out/initrd
+          ${optionalString config.boot.initrd.enable ''
+            ln -s ${initrdPath} $out/initrd
+          ''}
 
           ${optionalString (config.boot.initrd.secrets != { }) ''
             ln -s ${config.system.build.initialRamdiskSecretAppender}/bin/append-initrd-secrets $out
