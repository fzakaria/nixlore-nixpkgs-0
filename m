From: "William Phetsinorath" <william.phetsinorath@shikanime.studio>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/docker-image: conflicting with container runtime's resolv.conf
Date: Sat, 06 Jun 2026 22:27:13 +0000
Message-ID: <528965.patch.cb1b5ce80c20@nixpkgs.nixlore.dev>
In-Reply-To: <528965@nixpkgs.nixlore.dev>
References: <528965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528965/commits/cb1b5ce80c20195117ecbe343ccabd299ba6000d
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: William Phetsinorath <william.phetsinorath@shikanime.studio>
Change-Id: I2f8dc2275343c125927253359a3867c76a6a6964
---
 nixos/modules/virtualisation/docker-image.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/virtualisation/docker-image.nix b/nixos/modules/virtualisation/docker-image.nix
index 31136231339c..7583b339368f 100644
--- a/nixos/modules/virtualisation/docker-image.nix
+++ b/nixos/modules/virtualisation/docker-image.nix
@@ -10,6 +10,12 @@
     echo "docker" > /run/systemd/container
   '';
 
+  # Prevent resolvconf from overriding Docker managed resolv.conf
+  environment.etc."resolv.conf".enable = false;
+
+  # Let Docker manage /etc/resolv.conf
+  networking.resolvconf.enable = false;
+
   # Iptables do not work in Docker.
   networking.firewall.enable = false;
 
