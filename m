From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux/common-config: enable dm-verity FEC and root hash signatures
Date: Sat, 21 Nov 2026 04:38:36 +0000
Message-ID: <591152.patch.5da589d78cef@nixpkgs.nixlore.dev>
In-Reply-To: <591152@nixpkgs.nixlore.dev>
References: <591152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591152/commits/5da589d78cefb9aadb79ea659aba1ab8d4dec40e
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/os-specific/linux/kernel/common-config.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index cdd73b3b85ca..3d7e5a2159e6 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1195,6 +1195,9 @@ let
         UNIX = yes; # Unix domain sockets.
 
         MD = yes; # Device mapper (RAID, LVM, etc.)
+        DM_VERITY_FEC = yes;
+        DM_VERITY_VERIFY_ROOTHASH_SIG = yes;
+        DM_VERITY_VERIFY_ROOTHASH_SIG_SECONDARY_KEYRING = yes;
 
         # enable support for device trees and overlays
         OF = option yes;
