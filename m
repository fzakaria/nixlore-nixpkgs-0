From: "Mohammad Al-Ahdal" <mo@mohammad.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] limine: allow protocolOverride
Date: Mon, 24 Nov 2025 15:55:25 +0000
Message-ID: <464615.patch.d778d9ac6a00@nixpkgs.nixlore.dev>
In-Reply-To: <464615@nixpkgs.nixlore.dev>
References: <464615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464615/commits/d778d9ac6a00962780a0ce294677fe2c41a6bfc9
X-GitHub-Login: hackrdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../system/boot/loader/limine/limine-install.py        |  2 +-
 nixos/modules/system/boot/loader/limine/limine.nix     | 10 ++++++++++
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/loader/limine/limine-install.py b/nixos/modules/system/boot/loader/limine/limine-install.py
index a64f34eaefc3..6dbdf3807603 100644
--- a/nixos/modules/system/boot/loader/limine/limine-install.py
+++ b/nixos/modules/system/boot/loader/limine/limine-install.py
@@ -287,7 +287,7 @@ def xen_config_entry(
 
 def config_entry(levels: int, bootspec: BootSpec, label: str, time: str) -> str:
     entry = '/' * levels + label + '\n'
-    entry += 'protocol: linux\n'
+    entry += 'protocol: ' + config('protocolOverride') + '\n'
     entry += f'comment: {bootspec.label}, built on {time}\n'
     entry += 'kernel_path: ' + get_kernel_uri(bootspec.kernel) + '\n'
     entry += 'cmdline: ' + ' '.join(['init=' + bootspec.init] + bootspec.kernelParams).strip() + '\n'
diff --git a/nixos/modules/system/boot/loader/limine/limine.nix b/nixos/modules/system/boot/loader/limine/limine.nix
index 35e81d2afcfb..782e2f1aa586 100644
--- a/nixos/modules/system/boot/loader/limine/limine.nix
+++ b/nixos/modules/system/boot/loader/limine/limine.nix
@@ -34,6 +34,7 @@ let
       additionalFiles = cfg.additionalFiles;
       validateChecksums = cfg.validateChecksums;
       panicOnChecksumMismatch = cfg.panicOnChecksumMismatch;
+      protocolOverride = cfg.protocolOverride;
     }
   );
   defaultWallpaper = pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader.gnomeFilePath;
@@ -111,6 +112,15 @@ in
       '';
     };
 
+    protocolOverride = lib.mkOption {
+      default = "linux";
+      type = lib.types.str;
+      description = ''
+        Override the protocol for nixos entries.
+        Valid values are "linux", "limine", "multiboot", "multiboot1", "multiboot2", "efi", "bios".
+      '';
+    };
+
     validateChecksums = lib.mkEnableOption null // {
       default = true;
       description = ''
