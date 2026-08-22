From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] nixos/vellum: changes to match upstream module
Date: Sat, 22 Aug 2026 15:31:05 +0000
Message-ID: <555427.patch.6b67763b7255@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/6b67763b7255b919db007613f202a0d28ea8b49e
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/wayland/vellum.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/wayland/vellum.nix b/nixos/modules/services/wayland/vellum.nix
index ff42399a15b2..5c38c3183a33 100644
--- a/nixos/modules/services/wayland/vellum.nix
+++ b/nixos/modules/services/wayland/vellum.nix
@@ -64,9 +64,10 @@ in
       after = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       wantedBy = [ "graphical-session.target" ];
-      restartTriggers = [ "/etc/xdg/vellum/config.toml" ];
+      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
       serviceConfig = {
         ExecStart = getExe cfg.package;
+        Type = "exec";
         Restart = "on-failure";
       };
     };
