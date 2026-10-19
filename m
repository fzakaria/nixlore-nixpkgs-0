From: "WitteShadovv" <contact@witteshadovv.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nixos/portmaster: fix and extend docs
Date: Mon, 19 Oct 2026 13:09:44 +0000
Message-ID: <575990.patch.ba23bd74f07d@nixpkgs.nixlore.dev>
In-Reply-To: <575990@nixpkgs.nixlore.dev>
References: <575990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575990/commits/ba23bd74f07d5c87359875def092072a897c7beb
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The Firefox examples could never match: Portmaster identifies a
  process by /proc/<pid>/exe, and the firefox wrapper runs
  lib/firefox/firefox through a symlink. Use directory = "lib/firefox"
  like the LibreWolf example, and pkgs.curl in the packages example.
- devmode doesn't relax the API authentication, it turns it off for all
  local processes and users.
- Portmaster recognizes the system DNS resolver only at FHS paths, so
  with nscd, the default on NixOS, domains aren't attributed to the
  requesting apps and per-app domain rules don't apply. Recommend
  services.resolved.enable until Portmaster supports this.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 .../modules/services/networking/portmaster.md | 19 +++++++++++++++----
 .../services/networking/portmaster.nix        | 17 ++++++++++++-----
 2 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/portmaster.md b/nixos/modules/services/networking/portmaster.md
index 4b7d2c44fcce..a5950cc3c88d 100644
--- a/nixos/modules/services/networking/portmaster.md
+++ b/nixos/modules/services/networking/portmaster.md
@@ -10,15 +10,20 @@ per application. A minimal configuration is:
 ```
 
 The desktop client is installed in the system environment when the service is enabled and starts in the background with
-graphical sessions. It is authenticated through the package's immutable binary directory. Set
-`services.portmaster.settings.devmode = true` only when unrestricted browser or debugging access to
-`http://127.0.0.1:817` is required.
+graphical sessions. It is authenticated through the package's immutable binary directory. Only set
+`services.portmaster.settings.devmode = true` for debugging: it turns off authentication of the local API at
+`http://127.0.0.1:817`, so every local process and user gets full control over Portmaster.
 
 Portmaster's binary self-updater is disabled because Nix owns the installed files. Intelligence data updates remain
 enabled and are stored under {option}`services.portmaster.stateDir`.
 Changing `stateDir` does not automatically move Portmaster's existing state or remove module-managed files from its old
 location.
 
+Portmaster only recognizes the system's DNS resolver at fixed paths that don't exist on NixOS. Name lookups through nscd,
+which is enabled by default, are therefore attributed to an `nsncd` application instead of the requesting one, and
+per-application domain rules don't apply to them. Until Portmaster supports this, enable
+{option}`services.resolved.enable`, which lets Portmaster learn the resolved domains from systemd-resolved.
+
 ## Declarative configuration {#module-services-portmaster-declarative-configuration}
 
 Global settings can be set with {option}`services.portmaster.settings`. Later inputs override earlier inputs in this
@@ -41,7 +46,13 @@ added to their display names so that module-managed profiles are easy to recogni
 
     profiles = {
       Firefox = {
-        packages = [ pkgs.firefox ];
+        # The firefox wrapper starts lib/firefox/firefox, not bin/firefox.
+        packages = [
+          {
+            package = pkgs.firefox;
+            directory = "lib/firefox";
+          }
+        ];
         settings.filter.defaultAction = "permit";
       };
 
diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index 32fb6e8e1577..161e4c38107b 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -513,9 +513,11 @@ in
           type = types.bool;
           default = false;
           description = ''
-            Enable development mode, which relaxes local API authentication
-            for debugging and browser access to 127.0.0.1:817. The packaged
-            desktop client does not require this option.
+            Enable development mode for debugging. It turns off authentication
+            of the local API on 127.0.0.1:817, so every local process and user
+            gets full control over Portmaster, and pages served from
+            `localhost` can access the API. The packaged desktop client does
+            not require this option.
           '';
         };
       };
@@ -588,7 +590,7 @@ in
                 default = [ ];
                 example = literalExpression ''
                   [
-                    pkgs.firefox
+                    pkgs.curl
                     {
                       package = pkgs.go;
                       directory = "share/go/bin";
@@ -653,7 +655,12 @@ in
       example = literalExpression ''
         {
           Firefox = {
-            packages = [ pkgs.firefox ];
+            packages = [
+              {
+                package = pkgs.firefox;
+                directory = "lib/firefox";
+              }
+            ];
             settings.filter.defaultAction = "permit";
           };
         }
