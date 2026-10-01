From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] kanidm: remove handling of versions < 1.10
Date: Thu, 01 Oct 2026 19:48:48 +0000
Message-ID: <569150.patch.496f4ff176a9@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150/commits/496f4ff176a9fe7102e03115d479b4d336a5a332
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/kanidm/generic.nix | 23 -----------------------
 1 file changed, 23 deletions(-)

diff --git a/pkgs/servers/kanidm/generic.nix b/pkgs/servers/kanidm/generic.nix
index 9c5ee6266aa0..ee390a6411bd 100644
--- a/pkgs/servers/kanidm/generic.nix
+++ b/pkgs/servers/kanidm/generic.nix
@@ -18,7 +18,6 @@
   nix-update-script,
   pkg-config,
   udev,
-  openssl,
   sqlite,
   pam,
   bashInteractive,
@@ -76,38 +75,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
       socket_path = if stdenv.hostPlatform.isLinux then "/run/kanidmd/sock" else "/var/run/kanidm.socket";
       profile = {
         cpu_flags = if stdenv.hostPlatform.isx86_64 then "x86_64_legacy" else "none";
-      }
-      // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "1.5") {
         client_config_path = "/etc/kanidm/config";
         resolver_config_path = "/etc/kanidm/unixd";
         resolver_unix_shell_path = "${lib.getBin bashInteractive}/bin/bash";
         server_admin_bind_path = socket_path;
         server_config_path = "/etc/kanidm/server.toml";
         server_ui_pkg_path = "@htmx_ui_pkg_path@";
-      }
-      // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "1.8") {
         resolver_service_account_token_path = "/etc/kanidm/token";
-      }
-      // lib.optionalAttrs (lib.versionAtLeast finalAttrs.version "1.9") {
         server_migration_path = "/etc/kanidm/migrations.d";
       };
-      # lower required rust-version in Cargo.toml to allow backporting
-      rustVersion =
-        if lib.versionAtLeast finalAttrs.version "1.11" then
-          {
-            from = "1.96";
-            to = "1.95";
-          }
-        else
-          null;
     in
     ''
       cp ${format profile} libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml
       substituteInPlace libs/profiles/${finalAttrs.env.KANIDM_BUILD_PROFILE}.toml --replace-fail '@htmx_ui_pkg_path@' "$out/ui/hpkg"
-    ''
-    + lib.optionalString (rustVersion != null) ''
-      substituteInPlace Cargo.toml \
-        --replace-fail 'rust-version = "${rustVersion.from}"' 'rust-version = "${rustVersion.to}"'
     '';
 
   nativeBuildInputs = [
@@ -122,9 +102,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     udev
-  ]
-  ++ lib.optionals (lib.versionOlder finalAttrs.version "1.10") [
-    openssl
   ];
 
   # The UI needs to be in place before the tests are run.
