From: "Ali Heydari" <aliheidary1381@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/getty: fix helpLine
Date: Sun, 06 Sep 2026 11:48:48 +0000
Message-ID: <560508.patch.19ccaa8497df@nixpkgs.nixlore.dev>
In-Reply-To: <560508@nixpkgs.nixlore.dev>
References: <560508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560508/commits/19ccaa8497dfec8b9a456c03739be2e72fcd8857
X-GitHub-Login: aliheidary1381
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/ttys/getty.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
index 226391d6731f..54062bf855fa 100644
--- a/nixos/modules/services/ttys/getty.nix
+++ b/nixos/modules/services/ttys/getty.nix
@@ -159,7 +159,7 @@ in
     services.getty.greetingLine = mkDefault ''<<< Welcome to ${config.system.nixos.distroName} ${config.system.nixos.label} (\m) - \l >>>'';
     services.getty.helpLine = mkIf (
       config.documentation.nixos.enable && config.documentation.doc.enable
-    ) "\nRun 'nixos-help' for the NixOS manual.";
+    ) (mkDefault "\nRun 'nixos-help' for the NixOS manual.");
 
     systemd.additionalUpstreamSystemUnits = [
       "getty.target"
