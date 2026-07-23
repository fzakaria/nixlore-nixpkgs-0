From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/routinator: After/Want network-online.target
Date: Thu, 23 Jul 2026 02:10:41 +0000
Message-ID: <544745.patch.4acb73f61980@nixpkgs.nixlore.dev>
In-Reply-To: <544745@nixpkgs.nixlore.dev>
References: <544745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544745/commits/4acb73f619801afcead0eb0113a4903d67aea153
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the correct behavior because Routinator needs access to the network
being online, in order to actually download the respective files, hence why
network-online.target is more appropriate than network.target.
---
 nixos/modules/services/networking/routinator.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/routinator.nix b/nixos/modules/services/networking/routinator.nix
index 22b3c4aafd86..8ee743bf6ae6 100644
--- a/nixos/modules/services/networking/routinator.nix
+++ b/nixos/modules/services/networking/routinator.nix
@@ -140,7 +140,8 @@ in
     systemd.services.routinator = {
       description = "Routinator 3000 is free, open-source RPKI Relying Party software made by NLnet Labs.";
       wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
       path = with pkgs; [ rsync ];
       serviceConfig = {
         Type = "exec";
