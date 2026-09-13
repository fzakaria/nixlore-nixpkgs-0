From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/invoiceplane: auto migrate database
Date: Sun, 13 Sep 2026 13:07:03 +0000
Message-ID: <562877.patch.479d1603162b@nixpkgs.nixlore.dev>
In-Reply-To: <562877@nixpkgs.nixlore.dev>
References: <562877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562877/commits/479d1603162bb56eb82982eb35fdbd7ab31156ef
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 .../services/web-apps/invoiceplane.nix        | 32 +++++++++++++++++++
 2 files changed, 34 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dac36352bdda..596c60c73c3e 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -296,6 +296,8 @@
 
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
+- The Invoiceplane module now supports auto database migrations using cli controller, which gets triggered after every package version update.
+
 - `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
 
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
diff --git a/nixos/modules/services/web-apps/invoiceplane.nix b/nixos/modules/services/web-apps/invoiceplane.nix
index 617b5b4616b2..8c6af6d2c250 100644
--- a/nixos/modules/services/web-apps/invoiceplane.nix
+++ b/nixos/modules/services/web-apps/invoiceplane.nix
@@ -436,6 +436,38 @@ in
 
     }
 
+    {
+      # Auto migrate database
+
+      systemd.services = mapAttrs' (
+        hostName: cfg:
+        (nameValuePair "invoiceplane-migrate-database-${hostName}" {
+          wantedBy = [ "multi-user.target" ];
+          after = [
+            "phpfpm-invoiceplane-${hostName}.service"
+          ]
+          ++ optional cfg.database.createLocally "mysql.service";
+          script = ''
+            # Auto migrate database after version update
+            versionFile="${cfg.stateDir}/src-version"
+            version=$(cat "$versionFile" 2>/dev/null || echo 0)
+            if [[ $version != 0 && $version != ${(pkg hostName cfg).version} ]]; then
+              echo "Executing database migration"
+              ${lib.getExe config.services.phpfpm.phpPackage} index.php setup/cli/migrate
+            fi
+            echo ${(pkg hostName cfg).version} > "$versionFile"
+          '';
+          serviceConfig = {
+            Type = "oneshot";
+            User = user;
+            Group = webserver.group;
+            WorkingDirectory = "${pkg hostName cfg}";
+          };
+        })
+      ) eachSite;
+
+    }
+
     (mkIf (cfg.webserver == "caddy") {
       services.caddy = {
         enable = true;
