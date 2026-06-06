From: "Shikanime Deva" <22115108+shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/docker-image: prevent resolvconf from overriding Docker-managed resolv.conf
Date: Sat, 06 Jun 2026 22:27:14 +0000
Message-ID: <528965.patch.841a4d846bf3@nixpkgs.nixlore.dev>
In-Reply-To: <528965@nixpkgs.nixlore.dev>
References: <528965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528965/commits/841a4d846bf3b40fdc58ff8fc9b2bd195db12912
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docker bind-mounts /etc/resolv.conf at container runtime and uses its
own embedded DNS server (127.0.0.11) for resolution. The resolvconf
service must not manage the file or it will conflict with Docker.

mkForce is used for both environment.etc."resolv.conf".enable and
networking.resolvconf.enable because other modules or user
configuration may set these options.
---
 nixos/modules/virtualisation/docker-image.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/virtualisation/docker-image.nix b/nixos/modules/virtualisation/docker-image.nix
index 7583b339368f..914d9e9e0758 100644
--- a/nixos/modules/virtualisation/docker-image.nix
+++ b/nixos/modules/virtualisation/docker-image.nix
@@ -1,4 +1,4 @@
-{ ... }:
+{ lib, ... }:
 
 {
   imports = [
@@ -10,11 +10,14 @@
     echo "docker" > /run/systemd/container
   '';
 
-  # Prevent resolvconf from overriding Docker managed resolv.conf
-  environment.etc."resolv.conf".enable = false;
-
-  # Let Docker manage /etc/resolv.conf
-  networking.resolvconf.enable = false;
+  # Prevent resolvconf from overriding Docker-managed resolv.conf.
+  # Docker bind-mounts /etc/resolv.conf at container runtime and uses
+  # its own embedded DNS server (127.0.0.11) for resolution. The
+  # resolvconf service must not manage the file or it will conflict
+  # with Docker's DNS handling. mkForce is needed because other
+  # modules or user configuration may set these options.
+  environment.etc."resolv.conf".enable = lib.mkForce false;
+  networking.resolvconf.enable = lib.mkForce false;
 
   # Iptables do not work in Docker.
   networking.firewall.enable = false;
