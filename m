From: "Channing He" <channinghey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/komodo-periphery: fix path issues for docker, git, and system tools
Date: Thu, 10 Sep 2026 08:30:16 +0000
Message-ID: <561845.patch.f7febd59604c@nixpkgs.nixlore.dev>
In-Reply-To: <561845@nixpkgs.nixlore.dev>
References: <561845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561845/commits/f7febd59604cdb23bc4c554aad3e9237c6f9a0b6
X-GitHub-Login: ChanningHe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: RustyNova016
---
 nixos/modules/services/admin/komodo-periphery.nix | 15 ++++++++++-----
 nixos/tests/komodo-periphery.nix                  | 11 +++++++++++
 2 files changed, 21 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/admin/komodo-periphery.nix b/nixos/modules/services/admin/komodo-periphery.nix
index d4b0426903da..848409746720 100644
--- a/nixos/modules/services/admin/komodo-periphery.nix
+++ b/nixos/modules/services/admin/komodo-periphery.nix
@@ -560,6 +560,16 @@ in
       ++ lib.optional (cfg.dockerHost == null) "docker.service";
       wantedBy = [ "multi-user.target" ];
 
+      # Periphery shells out to `docker`, `docker compose` and `git` through `sh -c`.
+      path = [
+        pkgs.git
+        config.virtualisation.docker.package
+      ]
+      ++ lib.optionals (!cfg.disableTerminals) [
+        "/run/current-system/sw"
+        "/run/wrappers"
+      ];
+
       serviceConfig = {
         Type = "simple";
         User = cfg.user;
@@ -604,11 +614,6 @@ in
           // cfg.environment
         );
 
-        ExecSearchPath = lib.mkIf (!cfg.disableTerminals) [
-          "/run/current-system/sw/bin"
-          "/run/wrappers/bin"
-        ];
-
         EnvironmentFile = lib.mkIf (cfg.environmentFile != null) cfg.environmentFile;
 
         StateDirectory = "komodo-periphery";
diff --git a/nixos/tests/komodo-periphery.nix b/nixos/tests/komodo-periphery.nix
index e376ddee6506..1503493c81f0 100644
--- a/nixos/tests/komodo-periphery.nix
+++ b/nixos/tests/komodo-periphery.nix
@@ -44,6 +44,11 @@
   };
 
   testScript = ''
+    def with_unit_path(node, cmd):
+        """Run cmd with the PATH systemd hands to komodo-periphery.service."""
+        unit_path = "$(systemctl show -p Environment --value komodo-periphery | grep -o 'PATH=[^ ]*' | cut -d= -f2)"
+        node.succeed(f"export PATH={unit_path}; {cmd}")
+
     start_all()
 
     with subtest("Inbound periphery starts and serves /version"):
@@ -59,9 +64,15 @@
         periphery.succeed("test -d /var/lib/komodo-periphery/keys")
         periphery.succeed("test -d /var/lib/komodo-periphery/ssl")
 
+    with subtest("Service PATH provides docker, docker compose and git"):
+        with_unit_path(periphery, "command -v docker && command -v git && docker compose version")
+
     with subtest("Outbound periphery stays active despite unreachable core"):
         peripheryOutbound.wait_for_unit("komodo-periphery.service")
         peripheryOutbound.sleep(15)
         peripheryOutbound.succeed("systemctl is-active komodo-periphery")
+
+    with subtest("Terminal-enabled periphery sees system-wide tools on PATH"):
+        with_unit_path(peripheryOutbound, "command -v bash")
   '';
 }
