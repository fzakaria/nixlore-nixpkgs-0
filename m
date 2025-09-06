From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lms: clear ExecStart before overriding
Date: Sat, 06 Sep 2025 07:22:06 +0000
Message-ID: <440607.patch.4206b425d50c@nixpkgs.nixlore.dev>
In-Reply-To: <440607@nixpkgs.nixlore.dev>
References: <440607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440607/commits/4206b425d50c6d8c56f4012f4db1ab9bf314211b
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/audio/lms.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/audio/lms.nix b/nixos/modules/services/audio/lms.nix
index 8bfa017e191d..a13e27fe3eab 100644
--- a/nixos/modules/services/audio/lms.nix
+++ b/nixos/modules/services/audio/lms.nix
@@ -105,7 +105,10 @@ in
         serviceConfig = {
           User = config.users.users.lms.name;
           Group = config.users.groups.lms.name;
-          ExecStart = lib.mkForce "${pkgs.lms}/bin/lms ${generateConfig "lms.conf" cfg.settings}";
+          ExecStart = [
+            ""
+            "${pkgs.lms}/bin/lms ${generateConfig "lms.conf" cfg.settings}"
+          ];
         };
       };
       networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
