From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: allow overwriting generators from systemd.packages with the explicit ones from systemd.generators
Date: Sat, 25 Jul 2026 19:45:22 +0000
Message-ID: <545724.patch.635d973d12f2@nixpkgs.nixlore.dev>
In-Reply-To: <545724@nixpkgs.nixlore.dev>
References: <545724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545724/commits/635d973d12f29b87ce1852a91293878792c26fe0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index acfb213b98e0..73c994310efb 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -645,7 +645,7 @@ in
                   ln -s $hook $out/
                 done
               done
-              ${concatStrings (mapAttrsToList (exec: target: "ln -s ${target} $out/${exec};\n") links)}
+              ${concatStrings (mapAttrsToList (exec: target: "ln -fs ${target} $out/${exec};\n") links)}
             '';
 
         enabledUpstreamSystemUnits = filter (n: !elem n cfg.suppressedSystemUnits) upstreamSystemUnits;
