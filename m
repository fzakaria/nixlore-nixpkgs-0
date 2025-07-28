From: "Vladislav Grechannik" <vgrechannik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bcachefs: dedup bcachefs filesystems before unlocking
Date: Mon, 28 Jul 2025 16:18:26 +0000
Message-ID: <429126.patch.ba1e9a72db25@nixpkgs.nixlore.dev>
In-Reply-To: <429126@nixpkgs.nixlore.dev>
References: <429126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429126/commits/ba1e9a72db255775c843e0faf3b8273be82631da
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |  2 ++
 nixos/modules/tasks/filesystems/bcachefs.nix  | 21 ++++++++++++++++++-
 2 files changed, 22 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fa389018e997..03a9e7c3f615 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -232,6 +232,8 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `services.slurm` now supports slurmrestd usage through the `services.slurm.rest` NixOS options.
 
+- Encrypted bcachefs filesystem now prompts for a password only once during boot, even if mounted at multiple points.
+
 - The `services.calibre-web` systemd service has been hardened with additional sandboxing restrictions.
 
 - `services.kanidm` options for server, client and unix were moved under dedicated namespaces.
diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
index 481773991206..55e13a2ae3d1 100644
--- a/nixos/modules/tasks/filesystems/bcachefs.nix
+++ b/nixos/modules/tasks/filesystems/bcachefs.nix
@@ -89,6 +89,25 @@ let
         tryUnlock ${name} ${firstDevice fs}
       '';
 
+  groupByDevice = builtins.groupBy (fileSystem: fileSystem.value.device);
+
+  nameGrouped = lib.mapAttrs (
+    name: value: builtins.concatStringsSep "," (builtins.map (fileSystem: fileSystem.name) value)
+  );
+
+  reverseAttrs =
+    attrs:
+    builtins.foldl' (acc: x: acc // x) { } (
+      lib.mapAttrsToList (name: value: {
+        "${value}" = {
+          device = name;
+        };
+      }) attrs
+    );
+
+  dedupDevices =
+    fileSystems: reverseAttrs (nameGrouped (groupByDevice (lib.attrsToList fileSystems)));
+
   mkUnits =
     prefix: name: fs:
     let
@@ -282,7 +301,7 @@ in
         '';
 
         boot.initrd.postDeviceCommands = lib.mkIf (!config.boot.initrd.systemd.enable) (
-          commonFunctions + lib.concatStrings (lib.mapAttrsToList openCommand bootFs)
+          commonFunctions + lib.concatStrings (lib.mapAttrsToList openCommand (dedupDevices bootFs))
         );
 
         boot.initrd.systemd.services = lib.mapAttrs' (mkUnits "/sysroot") bootFs;
