From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] nixos/vellum: fix missing attribute on empty settings
Date: Sat, 22 Aug 2026 15:30:56 +0000
Message-ID: <555427.patch.815750b3a54f@nixpkgs.nixlore.dev>
In-Reply-To: <555427@nixpkgs.nixlore.dev>
References: <555427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555427/commits/815750b3a54f77ac348ad5c3ff6a9925f531bdb6
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this also makes it work for users who set their system-wide vellum
config through other means than nix
---
 nixos/modules/programs/vellum.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/vellum.nix b/nixos/modules/programs/vellum.nix
index 9c8e045213b0..810546e69301 100644
--- a/nixos/modules/programs/vellum.nix
+++ b/nixos/modules/programs/vellum.nix
@@ -67,7 +67,7 @@ in
       after = [ "graphical-session.target" ];
       partOf = [ "graphical-session.target" ];
       wantedBy = [ "graphical-session.target" ];
-      restartTriggers = [ config.environment.etc."xdg/vellum/config.toml".source ];
+      restartTriggers = [ "/etc/xdg/vellum/config.toml" ];
       serviceConfig = {
         ExecStart = "${getExe cfg.package} ${cfg.extraOptions}";
         Restart = "on-failure";
