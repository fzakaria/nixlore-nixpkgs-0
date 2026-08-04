From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: add warning about cfg.package
Date: Tue, 04 Aug 2026 16:18:35 +0000
Message-ID: <549200.patch.80c53c41ea6b@nixpkgs.nixlore.dev>
In-Reply-To: <549200@nixpkgs.nixlore.dev>
References: <549200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549200/commits/80c53c41ea6b977b1701ea689548316f46d4f0d9
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..b3fa0738126e 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -141,6 +141,10 @@ in
   };
 
   config = mkIf cfg.enable {
+    warnings =
+      lib.optional (!lib.pathExists "${cfg.package}/lib/systemd/system/tailscaled.service")
+        "`${cfg.package}` does not provide `lib/systemd/system/tailscaled.service`, so the change in `services.tailscale.package` may not be reflected in the systemd service";
+
     environment.systemPackages = [ cfg.package ]; # for the CLI
     systemd.packages = [ cfg.package ];
     systemd.services.tailscaled = {
