From: "Elliot Berman" <eberman@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uki: allow lists in the ukify conf file
Date: Thu, 15 Oct 2026 03:00:18 +0000
Message-ID: <574228.patch.b6c0626077a0@nixpkgs.nixlore.dev>
In-Reply-To: <574228@nixpkgs.nixlore.dev>
References: <574228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574228/commits/b6c0626077a04e3dfb2fc856fe0984eec85b2c10
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ukify allows lists in some keys (Initrd,Firmware,DeviceTreeAuto,SBAT).
listsAsDuplicateKeys is the correct behavior.
---
 nixos/modules/system/boot/uki.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/uki.nix b/nixos/modules/system/boot/uki.nix
index 79f7a909dc36..e668b2ac1c2b 100644
--- a/nixos/modules/system/boot/uki.nix
+++ b/nixos/modules/system/boot/uki.nix
@@ -11,7 +11,9 @@ let
 
   inherit (pkgs.stdenv.hostPlatform) efiArch;
 
-  format = pkgs.formats.ini { };
+  format = pkgs.formats.ini {
+    listsAsDuplicateKeys = true;
+  };
 
   ukiSettings = lib.filterAttrsRecursive (_: v: v != null) cfg.settings;
 in
