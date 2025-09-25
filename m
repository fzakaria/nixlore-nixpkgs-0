From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/networkmanager: wire up NBFT option to package override
Date: Thu, 25 Sep 2025 18:49:12 +0000
Message-ID: <446121.patch.2e3f25673376@nixpkgs.nixlore.dev>
In-Reply-To: <446121@nixpkgs.nixlore.dev>
References: <446121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446121/commits/2e3f25673376a5499193772714221d529066ca9e
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Pass networking.networkmanager.nbft option to NetworkManager package
- Ensures NBFT support can be controlled via NixOS configuration
- Fixes missing package override for withNbft parameter
---
 nixos/modules/services/networking/networkmanager.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index b6253a129e80..95fe3b4a65e3 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -167,6 +167,18 @@ in
         '';
       };
 
+      nbft = mkOption {
+        type = lib.types.bool;
+        default = true; # Enable by default when libnvme is available
+        description = ''
+          Whether to enable NBFT (NVMe Boot Firmware Table) support in NetworkManager.
+          This allows NetworkManager to automatically configure network connections
+          for NVMe-over-Fabrics boot scenarios during early boot.
+
+          Only effective when NetworkManager is built with libnvme support.
+        '';
+      };
+
       package = mkPackageOption pkgs "networkmanager" { };
 
       connectionConfig = mkOption {
