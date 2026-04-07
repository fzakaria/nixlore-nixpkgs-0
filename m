From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/31] nixos/getty: use 'or false' for documentation.{nixos,doc}.enable reads
Date: Tue, 07 Apr 2026 18:20:02 +0000
Message-ID: <507676.patch.467d06d8b027@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/467d06d8b02724f9d1b30ebe25f4cdddcb76ea92
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.documentation.{nixos,doc}.enable are defined in
misc/documentation.nix. Guard the reads in services.getty.helpLine
so getty.nix works without documentation.nix loaded.
---
 nixos/modules/services/ttys/getty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 283eb9911899..721746eed389 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -156,7 +156,7 @@ in
     # nixos.label would not rebuild manual pages
     services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
     services.getty.helpLine = mkIf (
-      config.documentation.nixos.enable && config.documentation.doc.enable
+      (config.documentation.nixos.enable or false) && (config.documentation.doc.enable or false)
     ) "\nRun 'nixos-help' for the NixOS manual.";
 
     systemd.additionalUpstreamSystemUnits = [
