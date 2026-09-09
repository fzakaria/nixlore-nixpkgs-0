From: "RustyNova" <rusty.nova.jsb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/komodo-periphery: add docker to the path
Date: Wed, 09 Sep 2026 14:51:56 +0000
Message-ID: <561629.patch.38c782aff92f@nixpkgs.nixlore.dev>
In-Reply-To: <561629@nixpkgs.nixlore.dev>
References: <561629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561629/commits/38c782aff92f93630140c642e2c83bee20e33f1a
X-GitHub-Login: RustyNova016
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Periphery requires the docker cli to spawn containers / stacks / prune / etc
---
 nixos/modules/services/admin/komodo-periphery.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
index d4b0426903da..70f0e3f07172 100644
--- a/nixos/modules/services/admin/komodo-periphery.nix
+++ b/nixos/modules/services/admin/komodo-periphery.nix
@@ -560,6 +560,9 @@ in
       ++ lib.optional (cfg.dockerHost == null) "docker.service";
       wantedBy = [ "multi-user.target" ];
 
+      # Periphery requires the docker cli to spawn containers / stacks / prune / etc
+      path = lib.mkIf (cfg.dockerHost == null) [ pkgs.docker ];
+
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
