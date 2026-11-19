From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Thu, 19 Nov 2026 10:11:47 +0000
Message-ID: <590318.patch.d43628db55ad@nixpkgs.nixlore.dev>
In-Reply-To: <590318@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318/commits/d43628db55ad9645590394e5d43c24e6980c6be7
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/system/nix-daemon.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/system/nix-daemon.nix b/nixos/modules/services/system/nix-daemon.nix
index 639fb45f3c49..b52a64e4211b 100644
--- a/nixos/modules/services/system/nix-daemon.nix
+++ b/nixos/modules/services/system/nix-daemon.nix
@@ -296,6 +296,9 @@ in
     systemd.sockets.nix-daemon.wantedBy = [ "sockets.target" ];
 
     systemd.services.nix-daemon = {
+      after = [ "nss-user-lookup.target" ];
+      wants = [ "nss-user-lookup.target" ];
+
       path = [
         nixPackage
         config.programs.ssh.package
