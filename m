From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/tests: remove password based sudo test in nixos-rebuild-target-host
Date: Mon, 01 Dec 2025 13:09:31 +0000
Message-ID: <466809.patch.283a928da113@nixpkgs.nixlore.dev>
In-Reply-To: <466809@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809/commits/283a928da1132e123b6b6a5248fa1667f681c7cb
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixos-rebuild-target-host.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
index 383295cef6b6..3a160677fc52 100644
--- a/nixos/tests/nixos-rebuild-target-host.nix
+++ b/nixos/tests/nixos-rebuild-target-host.nix
@@ -21,13 +21,11 @@
           connect-timeout = 1;
         };
 
-        environment.systemPackages = [ pkgs.passh ];
-
         system.includeBuildDependencies = true;
 
         virtualisation = {
           cores = 2;
-          memorySize = 2048;
+          memorySize = 3072;
         };
 
         system.build.privateKey = snakeOilPrivateKey;
@@ -149,7 +147,6 @@
 
       deployer.copy_from_host("${configFile "config-1-deployed"}", "/root/configuration-1.nix")
       deployer.copy_from_host("${configFile "config-2-deployed"}", "/root/configuration-2.nix")
-      deployer.copy_from_host("${configFile "config-3-deployed"}", "/root/configuration-3.nix")
       deployer.copy_from_host("${targetNetworkJSON}", "/root/target-network.json")
       deployer.copy_from_host("${targetConfigJSON}", "/root/target-configuration.json")
 
@@ -167,12 +164,6 @@
         target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
         assert target_hostname == "config-2-deployed", f"{target_hostname=}"
 
-      with subtest("Deploy to bob@target with password based sudo"):
-        # TODO: investigate why --ask-sudo-password from nixos-rebuild-ng is not working here
-        deployer.succeed(r'NIX_SSHOPTS=-t passh -c 3 -C -p ${nodes.target.users.users.bob.password} -P "\[sudo\] password" nixos-rebuild switch -I nixos-config=/root/configuration-3.nix --target-host bob@target --sudo &>/dev/console')
-        target_hostname = deployer.succeed("ssh alice@target cat /etc/hostname").rstrip()
-        assert target_hostname == "config-3-deployed", f"{target_hostname=}"
-
       with subtest("Deploy works with very long TMPDIR"):
         tmp_dir = "/var/folder/veryveryveryveryverylongpathnamethatdoesnotworkwithcontrolpath"
         deployer.succeed(f"mkdir -p {tmp_dir}")
