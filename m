From: "Arian van Putten" <arian.vanputten@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/systemd: make systemd.settings.Manager.{Global,Manager}Environment mergeable
Date: Wed, 01 Oct 2025 13:18:13 +0000
Message-ID: <447729.patch.2011f9f169f5@nixpkgs.nixlore.dev>
In-Reply-To: <447729@nixpkgs.nixlore.dev>
References: <447729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447729/commits/2011f9f169f5b0b005a97acf9d6a18ba63e25db3
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/systemd.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 9204a39ae352..054ac751e842 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -425,6 +425,16 @@ in
       '';
       type = lib.types.submodule {
         freeformType = types.attrsOf unitOption;
+        options = {
+          DefaultEnvironment = lib.mkOption {
+            type = lib.types.separatedString " ";
+            description = "Configures environment variables passed to all executed processes.";
+          };
+          ManagerEnvironment = lib.mkOption {
+            type = lib.types.separatedString " ";
+            description = "Sets variables for the manager process itself.";
+          };
+        };
       };
       example = {
         WatchdogDevice = "/dev/watchdog";
