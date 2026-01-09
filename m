From: "Ben" <38633150+Ben9986@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onedrive: change onedrive-launcher target to network-online
Date: Fri, 09 Jan 2026 22:47:17 +0000
Message-ID: <478557.patch.412d445527cc@nixpkgs.nixlore.dev>
In-Reply-To: <478557@nixpkgs.nixlore.dev>
References: <478557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478557/commits/412d445527cc4cd890e68583180211b1a6243404
X-GitHub-Login: Ben9986
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

default target was causing the launched services to crash as there was no network. This fixes that.
---
 nixos/modules/services/networking/onedrive.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
index f7d1f0d0de5c..5186f7eeba51 100644
--- a/nixos/modules/services/networking/onedrive.nix
+++ b/nixos/modules/services/networking/onedrive.nix
@@ -53,7 +53,7 @@ in
     };
 
     systemd.user.services.onedrive-launcher = {
-      wantedBy = [ "default.target" ];
+      wantedBy = [ "network-online.target" ];
       serviceConfig = {
         Type = "oneshot";
         ExecStart = "${onedriveLauncher}/bin/onedrive-launcher";
