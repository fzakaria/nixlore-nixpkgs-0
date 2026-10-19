From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] nixos/portmaster: use the configured API address for profile sync
Date: Mon, 19 Oct 2026 13:09:41 +0000
Message-ID: <575990.patch.a346447c5384@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/a346447c53845d3929426bab0600144211c819cb
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The profile sync always used 127.0.0.1:817, so it failed after about a
minute when core/listenAddress was changed in settings. Use that
setting, either flat or nested. Like Portmaster itself, use the default
if the setting is missing or doesn't match Portmaster's validation
regex for IPv4:port and [IPv6]:port addresses.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../services/networking/portmaster.nix        | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index 757d52513da2..32fb6e8e1577 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -253,7 +253,20 @@ let
   runtimeConfigManagedMarkerPath = "${stateDir}/.config.json.nix-managed";
   profilesApiKeyPath = "${configDir}/nix-managed-profiles-api-key";
 
-  profilesApiBaseUrl = "http://127.0.0.1:817/api/v1";
+  # Portmaster ignores a listen address that doesn't match this validation
+  # regex from base/api/config.go and listens on the default address instead.
+  apiListenAddressRegex = "[0-9]{1,3}.[0-9]{1,3}.[0-9]{1,3}.[0-9]{1,3}:[0-9]{1,5}|\\[[:0-9A-Fa-f]+]:[0-9]{1,5}";
+  configuredApiListenAddress =
+    cfg.settings."core/listenAddress" or cfg.settings.core.listenAddress or null;
+  apiListenAddress =
+    if
+      builtins.isString configuredApiListenAddress
+      && builtins.match apiListenAddressRegex configuredApiListenAddress != null
+    then
+      configuredApiListenAddress
+    else
+      "127.0.0.1:817";
+  profilesApiBaseUrl = "http://${apiListenAddress}/api/v1";
   profilesPingUrl = "${profilesApiBaseUrl}/ping";
   profilesImportUrl = "${profilesApiBaseUrl}/sync/profile/import?allowReplace";
 
@@ -655,6 +668,11 @@ in
         fingerprints creates a different Portmaster identity and can leave the
         previous imported profile behind. Removing a declaration does not delete
         a previously imported profile.
+
+        The profiles are imported through the API address set with
+        `core/listenAddress` in {option}`settings`; an address set only in
+        {option}`settingsFile`, in {option}`secretsFile` or with
+        `--api-address` in {option}`extraArgs` is not used for this.
       '';
     };
 
