From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 00:54:16 +0000
Message-ID: <584225.patch.0576064362c2@nixpkgs.nixlore.dev>
In-Reply-To: <584225@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225/commits/0576064362c2c603433e799c5aa93f3db699d712
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module creates the tun device without an owner and runs tayga
without any capabilities, on Linux 7.3.3 tayga now fails with "Unable
to attach tun device nat64, aborting: Operation not permitted".

Fix by giving the tun to a tayga-tun group that tayga joins.
---
 nixos/modules/services/networking/tayga.nix | 4 ++++
 nixos/tests/tayga.nix                       | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
index b6ed216d1992..ce1f271272a8 100644
--- a/nixos/modules/services/networking/tayga.nix
+++ b/nixos/modules/services/networking/tayga.nix
@@ -164,10 +164,13 @@ in
       }
     ];
 
+    users.groups.tayga-tun = { };
+
     networking.interfaces."${cfg.tunDevice}" = {
       virtual = true;
       virtualType = "tun";
       virtualOwner = null;
+      virtualGroup = config.users.groups.tayga-tun.name;
       ipv4 = {
         addresses = [
           {
@@ -222,6 +225,7 @@ in
         ];
         StateDirectory = "tayga";
         DynamicUser = true;
+        SupplementaryGroups = [ config.users.groups.tayga-tun.name ];
         MemoryDenyWriteExecute = true;
         RestrictRealtime = true;
         RestrictSUIDSGID = true;
diff --git a/nixos/tests/tayga.nix b/nixos/tests/tayga.nix
index 61e7724a9413..73b740652b49 100644
--- a/nixos/tests/tayga.nix
+++ b/nixos/tests/tayga.nix
@@ -277,6 +277,12 @@
       with subtest("Wait for tayga"):
         router.wait_for_unit("tayga.service")
 
+      with subtest("The tun device is owned by the tayga-tun group"):
+        # Linux >= 7.3.3 requires CAP_NET_ADMIN to attach to an ownerless
+        # tun device, which tayga does not have.
+        out = router.succeed("ip -details link show nat64")
+        assert "group tayga-tun" in out, out
+
       with subtest("Test ICMP server -> client"):
         server.wait_until_succeeds("ping -c 3 192.0.2.42 >&2")
 
