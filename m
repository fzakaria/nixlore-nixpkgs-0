From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.lasuite-docs: run in nspawn container
Date: Mon, 18 May 2026 14:11:40 +0000
Message-ID: <521596.patch.2d2c7dc04c73@nixpkgs.nixlore.dev>
In-Reply-To: <521596@nixpkgs.nixlore.dev>
References: <521596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521596/commits/2d2c7dc04c73dd3cf9c58c69c047896993382ea1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/lasuite-docs.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/web-apps/lasuite-docs.nix b/nixos/tests/web-apps/lasuite-docs.nix
index d57a9158779d..9e3eb4e234f3 100644
--- a/nixos/tests/web-apps/lasuite-docs.nix
+++ b/nixos/tests/web-apps/lasuite-docs.nix
@@ -14,12 +14,9 @@ in
     soyouzpanda
   ];
 
-  nodes.machine =
+  containers.machine =
     { pkgs, ... }:
     {
-      virtualisation.diskSize = 4 * 1024;
-      virtualisation.memorySize = 4 * 1024;
-
       networking.hosts."127.0.0.1" = [ domain ];
 
       environment.systemPackages = with pkgs; [
