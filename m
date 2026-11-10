From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nvmetcfg: start network-online.target before waiting
Date: Tue, 10 Nov 2026 02:11:49 +0000
Message-ID: <585870.patch.70ce1246eb81@nixpkgs.nixlore.dev>
In-Reply-To: <585870@nixpkgs.nixlore.dev>
References: <585870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585870/commits/70ce1246eb81ca5a8f03427a0443cff645ab2614
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nvmetcfg.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/nvmetcfg.nix b/nixos/tests/nvmetcfg.nix
index 4720ac754378..5b14e6334e2b 100644
--- a/nixos/tests/nvmetcfg.nix
+++ b/nixos/tests/nvmetcfg.nix
@@ -35,11 +35,13 @@
         server.succeed("nvmet namespace add ${subsystem} 1 /dev/vdb")
 
       with subtest("Bind subsystem to port"):
+        server.systemctl("start network-online.target")
         server.wait_for_unit("network-online.target")
         server.succeed("nvmet port add 1 tcp [::]:4420")
         server.succeed("nvmet port add-subsystem 1 ${subsystem}")
 
       with subtest("Discover and connect to available subsystems"):
+        client.systemctl("start network-online.target")
         client.wait_for_unit("network-online.target")
         assert "subnqn:  ${subsystem}" in client.succeed("nvme discover --transport=tcp --traddr=server --trsvcid=4420")
         client.succeed("nvme connect-all --transport=tcp --traddr=server --trsvcid=4420")
