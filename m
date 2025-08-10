From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/network-interfaces: add packages to corePackages
Date: Sun, 10 Aug 2025 21:20:37 +0000
Message-ID: <432630.patch.f087e5c94b5d@nixpkgs.nixlore.dev>
In-Reply-To: <432630@nixpkgs.nixlore.dev>
References: <432630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432630/commits/f087e5c94b5d4c1f9f739032a309dcc1af1e646a
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows users to override (i.e. exclude) these packages from their
system closure if they don't need them.
---
 nixos/modules/tasks/network-interfaces.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
index 6f4ef6492026..09b6cec4e7ea 100644
--- a/nixos/modules/tasks/network-interfaces.nix
+++ b/nixos/modules/tasks/network-interfaces.nix
@@ -1767,7 +1767,7 @@ in
       text = cfg.hostName + "\n";
     };
 
-    environment.systemPackages = [
+    environment.corePackages = [
       pkgs.host
       pkgs.hostname-debian
       pkgs.iproute2
