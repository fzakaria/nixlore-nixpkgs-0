From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lix: load tun kmod for pasta
Date: Mon, 25 May 2026 22:47:23 +0000
Message-ID: <524227.patch.abae498e4308@nixpkgs.nixlore.dev>
In-Reply-To: <524227@nixpkgs.nixlore.dev>
References: <524227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524227/commits/abae498e43080ccf7df78643034b0841fab1ee86
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With kernel lockdown the tun kmod is not necessarily available in stage2,
but Lix dependes on it through pasta.

nix-daemon[682677]: remote pid 682659 is user build (trusted)
nix-daemon[682711]: Failed to open() /dev/net/tun: No such device
nix-daemon[682702]: Failed to set up tap device in namespace

(cherry picked from commit 34fbf0285a2e03c296417a45eddb96ddde13a598)
---
 nixos/modules/programs/lix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/lix.nix b/nixos/modules/programs/lix.nix
index d87ff84eafba..44402ac00ca3 100644
--- a/nixos/modules/programs/lix.nix
+++ b/nixos/modules/programs/lix.nix
@@ -47,6 +47,9 @@ in
 
 {
   config = lib.mkIf (cfg.enable && nixPackage.pname == "lix") {
+    # Require the tun kernel module for pasta, can be disabled if pasta is not used.
+    boot.kernelModules.tun = lib.mkDefault true;
+
     environment.systemPackages = [
       nixPackage
       pkgs.nix-info
