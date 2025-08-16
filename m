From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rosetta: use binary magics from utils
Date: Sat, 16 Aug 2025 04:07:11 +0000
Message-ID: <434136.patch.a32e4ad16b35@nixpkgs.nixlore.dev>
In-Reply-To: <434136@nixpkgs.nixlore.dev>
References: <434136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434136/commits/a32e4ad16b35f70a4e35cb1febead091f0d5db9a
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/rosetta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/rosetta.nix b/nixos/modules/virtualisation/rosetta.nix
index 2f1310f95db5..5ac069f89ede 100644
--- a/nixos/modules/virtualisation/rosetta.nix
+++ b/nixos/modules/virtualisation/rosetta.nix
@@ -2,6 +2,7 @@
   config,
   lib,
   pkgs,
+  utils,
   ...
 }:
 
@@ -72,8 +73,7 @@ in
 
       # The required flags for binfmt are documented by Apple:
       # https://developer.apple.com/documentation/virtualization/running_intel_binaries_in_linux_vms_with_rosetta
-      magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
-      mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
+      inherit (utils.binfmtMagics.x86_64-linux) magicOrExtension mask;
       fixBinary = true;
       matchCredentials = true;
       preserveArgvZero = false;
