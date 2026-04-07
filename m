From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] nixos/resolved: use 'or false' for services.dnsmasq reads
Date: Tue, 07 Apr 2026 18:19:52 +0000
Message-ID: <507676.patch.c2bba96f4a2d@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/c2bba96f4a2d1125d5b9f1a6a73309400bef5657
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

resolved.nix reads services.dnsmasq.enable and resolveLocalQueries,
defined in services/networking/dnsmasq.nix.
---
 nixos/modules/system/boot/resolved.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
index 6760dab044e9..3154a3425545 100644
--- a/nixos/modules/system/boot/resolved.nix
+++ b/nixos/modules/system/boot/resolved.nix
@@ -28,7 +28,8 @@ let
 
   cfg = config.services.resolved;
 
-  dnsmasqResolve = config.services.dnsmasq.enable && config.services.dnsmasq.resolveLocalQueries;
+  dnsmasqResolve =
+    (config.services.dnsmasq.enable or false) && (config.services.dnsmasq.resolveLocalQueries or false);
 
   transformSettings =
     settings:
