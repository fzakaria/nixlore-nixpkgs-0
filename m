From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/reframe: enable upstream units with asDropin override
Date: Fri, 30 Oct 2026 01:10:56 +0000
Message-ID: <580760.patch.2b7a2c166491@nixpkgs.nixlore.dev>
In-Reply-To: <580760@nixpkgs.nixlore.dev>
References: <580760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580760/commits/2b7a2c1664910ccdfabba69a02506858fb625364
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/reframe.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/reframe.nix b/nixos/modules/services/networking/reframe.nix
index 6e92cadfd29a..cdd394dfd88b 100644
--- a/nixos/modules/services/networking/reframe.nix
+++ b/nixos/modules/services/networking/reframe.nix
@@ -74,6 +74,7 @@ in
     systemd.services = lib.mapAttrs' (
       name: _:
       lib.nameValuePair "reframe-server@${name}" {
+        overrideStrategy = "asDropin";
         wantedBy = [ "multi-user.target" ];
       }
     ) cfg.configs;
