From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/accounts-daemon: add nss module path to service
Date: Sun, 20 Sep 2026 23:12:53 +0000
Message-ID: <565369.patch.29616af29508@nixpkgs.nixlore.dev>
In-Reply-To: <565369@nixpkgs.nixlore.dev>
References: <565369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565369/commits/29616af29508c06d8583f1bcdb3fbe9082b9a020
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The accounts-daemon service looks up user accounts, so it needs access
to the NSS shared libraries.
---
 nixos/modules/services/desktops/accountsservice.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktops/accountsservice.nix b/nixos/modules/services/desktops/accountsservice.nix
index fd328e357ce2..a86b90eb3e89 100644
--- a/nixos/modules/services/desktops/accountsservice.nix
+++ b/nixos/modules/services/desktops/accountsservice.nix
@@ -48,6 +48,7 @@
 
           # Accounts daemon looks for dbus interfaces in $XDG_DATA_DIRS/accountsservice
           environment.XDG_DATA_DIRS = "${config.system.path}/share";
+          environment.LD_LIBRARY_PATH = config.system.nssModules.path;
 
         }
         (
