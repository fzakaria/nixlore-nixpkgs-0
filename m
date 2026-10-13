From: "stevelr" <stevelr.git@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/programs/extra-container: add package option
Date: Tue, 13 Oct 2026 21:55:53 +0000
Message-ID: <573790.patch.8378b5af6db0@nixpkgs.nixlore.dev>
In-Reply-To: <573790@nixpkgs.nixlore.dev>
References: <573790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573790/commits/8378b5af6db0977059579a46978a46de402cecc8
X-GitHub-Login: stevelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: stevelr <stevelr.git@pm.me>
---
 nixos/modules/programs/extra-container.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/extra-container.nix b/nixos/modules/programs/extra-container.nix
index 30b0785ad47f..1cb0c9b9bbd8 100644
--- a/nixos/modules/programs/extra-container.nix
+++ b/nixos/modules/programs/extra-container.nix
@@ -14,9 +14,10 @@ in
       extra-container, a tool for running declarative NixOS containers
       without host system rebuilds
     '';
+    programs.extra-container.package = lib.mkPackageOption pkgs "extra-container" { };
   };
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ pkgs.extra-container ];
+    environment.systemPackages = [ cfg.package ];
     boot.extraSystemdUnitPaths = [ "/etc/systemd-mutable/system" ];
   };
 }
