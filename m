From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/google-compute-config: avoid IFD for modprobe blacklist
Date: Tue, 05 May 2026 12:26:48 +0000
Message-ID: <516844.patch.28820e43631b@nixpkgs.nixlore.dev>
In-Reply-To: <516844@nixpkgs.nixlore.dev>
References: <516844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516844/commits/28820e43631b4ca3a8235171968b0e6cd2479b2a
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

readFile on a derivation output forces a build during evaluation.
Symlink the upstream file via environment.etc instead, matching the
adjacent sysctl.d handling.
---
 nixos/modules/virtualisation/google-compute-config.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
index 8f9e2b4f4075..35ea7f439179 100644
--- a/nixos/modules/virtualisation/google-compute-config.nix
+++ b/nixos/modules/virtualisation/google-compute-config.nix
@@ -11,7 +11,6 @@ let
     mkDefault
     mkIf
     optional
-    readFile
     ;
 in
 
@@ -117,7 +116,8 @@ in
 
   users.groups.google-sudoers = mkIf config.users.mutableUsers { };
 
-  boot.extraModprobeConfig = readFile "${pkgs.google-guest-configs}/etc/modprobe.d/gce-blacklist.conf";
+  environment.etc."modprobe.d/gce-blacklist.conf".source =
+    "${pkgs.google-guest-configs}/etc/modprobe.d/gce-blacklist.conf";
 
   environment.etc."sysctl.d/60-gce-network-security.conf".source =
     "${pkgs.google-guest-configs}/etc/sysctl.d/60-gce-network-security.conf";
