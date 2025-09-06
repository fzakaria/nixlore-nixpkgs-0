From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lms: override ExecStart
Date: Sat, 06 Sep 2025 07:22:05 +0000
Message-ID: <440607.patch.1d9f880ee06e@nixpkgs.nixlore.dev>
In-Reply-To: <440607@nixpkgs.nixlore.dev>
References: <440607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440607/commits/1d9f880ee06e45b937134eb294aed5066625a290
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/lms.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/audio/lms.nix b/nixos/modules/services/audio/lms.nix
index b506fb88a7ff..8bfa017e191d 100644
--- a/nixos/modules/services/audio/lms.nix
+++ b/nixos/modules/services/audio/lms.nix
@@ -102,12 +102,10 @@ in
       systemd.services.lmsd = {
         enable = true;
         wantedBy = [ "multi-user.target" ];
-        script = ''
-          ${pkgs.lms}/bin/lms ${generateConfig "lms.conf" cfg.settings}
-        '';
         serviceConfig = {
           User = config.users.users.lms.name;
           Group = config.users.groups.lms.name;
+          ExecStart = lib.mkForce "${pkgs.lms}/bin/lms ${generateConfig "lms.conf" cfg.settings}";
         };
       };
       networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
