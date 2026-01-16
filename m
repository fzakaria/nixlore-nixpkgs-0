From: "DESPsyched" <priyanshu.tripathi@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/patroni: use lib.getExe
Date: Fri, 16 Jan 2026 16:03:07 +0000
Message-ID: <480738.patch.4b07e496c3a8@nixpkgs.nixlore.dev>
In-Reply-To: <480738@nixpkgs.nixlore.dev>
References: <480738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480738/commits/4b07e496c3a829e5088b27b2f80ddd4de49cb02f
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/cluster/patroni/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/cluster/patroni/default.nix b/nixos/modules/services/cluster/patroni/default.nix
index aa44adb9b02c..3b3e5d03a35b 100644
--- a/nixos/modules/services/cluster/patroni/default.nix
+++ b/nixos/modules/services/cluster/patroni/default.nix
@@ -254,7 +254,7 @@ in
               lib.mapAttrs (name: path: ''export ${name}="$(< ${lib.escapeShellArg path})"'') cfg.environmentFiles
             )
           )}
-          exec ${pkgs.patroni}/bin/patroni ${configFile}
+          exec ${lib.getExe pkgs.patroni} ${configFile}
         '';
 
         serviceConfig = lib.mkMerge [
