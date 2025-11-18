From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/temporal: tests: Disable DHCP
Date: Tue, 18 Nov 2025 15:15:58 +0000
Message-ID: <462916.patch.93f8481521b7@nixpkgs.nixlore.dev>
In-Reply-To: <462916@nixpkgs.nixlore.dev>
References: <462916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462916/commits/93f8481521b7a36df95fc076262961b9838ff3a0
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes odd issue between network coming up and gRPC failing immediately
afterward
---
 nixos/tests/temporal.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/temporal.nix b/nixos/tests/temporal.nix
index 13d9d36b415e..9373e5ad3e7e 100644
--- a/nixos/tests/temporal.nix
+++ b/nixos/tests/temporal.nix
@@ -11,6 +11,7 @@
         {
           virtualisation.cores = 2;
 
+          networking.useDHCP = false;
           networking.firewall.allowedTCPPorts = [ 7233 ];
 
           environment.systemPackages = [
