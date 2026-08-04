From: "kai" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dbus: fix "ignoring duplicate name" errors
Date: Tue, 04 Aug 2026 18:22:05 +0000
Message-ID: <549241.patch.d71443d19c9c@nixpkgs.nixlore.dev>
In-Reply-To: <549241@nixpkgs.nixlore.dev>
References: <549241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549241/commits/d71443d19c9c5cd8bea0139956cb734b23e5ee4a
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/system/dbus.nix            | 6 ------
 nixos/modules/system/boot/systemd.nix             | 5 ++++-
 3 files changed, 6 insertions(+), 7 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b0a90013b325..ba626b0eac85 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -201,6 +201,8 @@
   Deployments running the server and worker in the same network namespace must also set at least the worker
   `AUTHENTIK_LISTEN__HTTP` address so that the server and worker do not bind to the same address.
 
+- `system.path` is no longer included as a search path in the configuration of the D‑Bus system‑wide or session‑wide message bus. D‑Bus configuration files are also no longer exposed under `/run/current‑system/sw`. This means D‑Bus configuration files must now be managed and installed via `services.dbus.packages` and can no longer be installed through `environment.systemPackages`.
+
 - `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
 
 - `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
index 3e4b4ecd1530..3e9d42e2c4fa 100644
--- a/nixos/modules/services/system/dbus.nix
+++ b/nixos/modules/services/system/dbus.nix
@@ -120,11 +120,6 @@ in
 
       environment.etc."dbus-1".source = configDir;
 
-      environment.pathsToLink = [
-        "/etc/dbus-1"
-        "/share/dbus-1"
-      ];
-
       users.users.messagebus = {
         uid = config.ids.uids.messagebus;
         description = "D-Bus system message bus daemon user";
@@ -147,7 +142,6 @@ in
 
       services.dbus.packages = [
         cfg.dbusPackage
-        config.system.path
       ];
 
       systemd.user.sockets.dbus.wantedBy = [
diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index a2078f1ce456..12c65d3b8b0d 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -692,7 +692,10 @@ in
         "sysctl.d/50-default.conf".source = "${cfg.package}/example/sysctl.d/50-default.conf";
       };
 
-    services.dbus.enable = true;
+    services.dbus = {
+      enable = true;
+      packages = [ cfg.package ];
+    };
 
     users.users.systemd-network = {
       uid = config.ids.uids.systemd-network;
