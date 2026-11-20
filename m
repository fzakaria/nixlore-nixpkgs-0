From: "Muntasir Mahmud" <muntasir.joypurhat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dux-files: don't hide session PATH from user service
Date: Fri, 20 Nov 2026 10:52:41 +0000
Message-ID: <590810.patch.4c9726dac3c3@nixpkgs.nixlore.dev>
In-Reply-To: <590810@nixpkgs.nixlore.dev>
References: <590810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590810/commits/4c9726dac3c344a20b3b66b30ed54445af104d92
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muntasir Mahmud <muntasir.joypurhat@gmail.com>
---
 nixos/modules/programs/dux-files.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/programs/dux-files.nix b/nixos/modules/programs/dux-files.nix
index bf60c1beb831..714fb77c1b86 100644
--- a/nixos/modules/programs/dux-files.nix
+++ b/nixos/modules/programs/dux-files.nix
@@ -58,6 +58,7 @@ in
     systemd.user.services.dfiles = lib.mkIf cfg.systemd.enable {
       wantedBy = [ cfg.systemd.target ];
       restartIfChanged = cfg.systemd.restartIfChanged;
+      enableDefaultPath = false;
     };
 
     xdg.portal = lib.mkIf cfg.portal.enable {
