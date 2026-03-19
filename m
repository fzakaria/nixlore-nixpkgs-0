From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: fix permissions on pcscd user
Date: Thu, 19 Mar 2026 14:50:13 +0000
Message-ID: <501325.patch.6c1d73faa8bc@nixpkgs.nixlore.dev>
In-Reply-To: <501325@nixpkgs.nixlore.dev>
References: <501325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501325/commits/6c1d73faa8bc3c179e11e63e316d84345361833b
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/hardware/pcscd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index f7e23df84f01..877e4291ce1e 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -140,6 +140,7 @@ in
     users.users.pcscd = {
       isSystemUser = true;
       group = "pcscd";
+      extraGroups = [ "usb" ];
     };
 
     users.groups.pcscd = { };
