From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/printers: make ensure-printers partOf cups
Date: Wed, 27 May 2026 21:09:01 +0000
Message-ID: <525012.patch.d263c56212b2@nixpkgs.nixlore.dev>
In-Reply-To: <525012@nixpkgs.nixlore.dev>
References: <525012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525012/commits/d263c56212b29284014a90edb47d33f2f80a7eb1
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without partOf, restarting cups would not cause printers to be ensured again, which is a problem when using the services.printing.stateless
---
 nixos/modules/hardware/printers.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index 23f656579fe6..63d85c41c9dd 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -134,6 +134,7 @@ in
     systemd.services.ensure-printers = {
       description = "Ensure NixOS-configured CUPS printers";
       wantedBy = [ "multi-user.target" ];
+      partOf = [ "cups.service" ];
       wants = [ "cups.service" ];
       after = [ "cups.service" ];
 
