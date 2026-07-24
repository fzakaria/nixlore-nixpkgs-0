From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/release-notes: Add Lidarr breaking changes to notes
Date: Fri, 24 Jul 2026 20:44:13 +0000
Message-ID: <545384.patch.4bb5b93cba47@nixpkgs.nixlore.dev>
In-Reply-To: <545384@nixpkgs.nixlore.dev>
References: <545384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545384/commits/4bb5b93cba47a37db41a19cb08cea7fd362f8efc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/services/misc/servarr/lidarr.nix    | 4 ++--
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 15365b49c57e..32e7a7db6a11 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -85,6 +85,8 @@
 
 - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
 
+- Lidarr's systemd unit hardening now requires that directories owned by Lidarr are passed to `services.lidarr.libraryPaths`, and directories not managed by Lidarr are passed to `systemd.services.lidarr.serviceConfig.BindReadOnlyPaths` or `systemd.services.lidarr.serviceConfig.BindPaths`.
+
 - String values passed to `services.phpfpm.settings`, `services.phpfpm.pools.<name>.phpEnv`, and `services.phpfpm.pools.<name>.settings` are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
 
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
diff --git a/nixos/modules/services/misc/servarr/lidarr.nix b/nixos/modules/services/misc/servarr/lidarr.nix
index 352845f725b5..bb73d7f92c37 100644
--- a/nixos/modules/services/misc/servarr/lidarr.nix
+++ b/nixos/modules/services/misc/servarr/lidarr.nix
@@ -88,7 +88,7 @@ in
         mode = "0700";
       };
     }
-    // lib.genAttrs cfg.libraryPath (_: {
+    // lib.genAttrs cfg.libraryPaths (_: {
       d = {
         inherit (cfg) user group;
         mode = cfg.libraryPermissions;
@@ -164,7 +164,7 @@ in
         ProtectKernelModules = true;
         ProtectHostname = true;
         ProtectKernelTunables = true;
-        ProtectControlGroup = true;
+        ProtectControlGroups = true;
         RemoveIPC = true;
         RestrictRealtime = true;
         RestrictNamespaces = true;
