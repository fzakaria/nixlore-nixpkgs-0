From: "Evan Goode" <mail@evangoo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drasl: 3.4.4 -> 4.0.2
Date: Fri, 28 Aug 2026 02:39:48 +0000
Message-ID: <557231.patch.1a0d96863196@nixpkgs.nixlore.dev>
In-Reply-To: <557231@nixpkgs.nixlore.dev>
References: <557231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557231/commits/1a0d96863196cb969dd45ad0d3b58a6f63cf919a
X-GitHub-Login: evan-goode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 ++
 .../manual/release-notes/rl-2611.section.md   |  2 ++
 nixos/modules/services/web-apps/drasl.nix     | 24 +++++++++++++++++++
 pkgs/by-name/dr/drasl/package.nix             | 10 ++++----
 4 files changed, 33 insertions(+), 5 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index ee4ff562face..814d0176d74a 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -118,6 +118,8 @@
 
 - Gradle 7 has been removed because it is end-of-life. Please [upgrade to a newer version of Gradle](https://docs.gradle.org/current/userguide/upgrading_version_7.html).
 
+- `drasl` 4.0.0 has restructured its configuration options for user registration. See the [release notes](https://github.com/unmojang/drasl/blob/master/doc/release-notes.md#drasl-400).
+
 - `hurl` has been updated to `8.x.x` which has some breaking changes. See [upstream changelog](https://github.com/Orange-OpenSource/hurl/releases/tag/8.0.0) for details.
 
 - `amtterm` has been updated to 1.8. `amtterm` and `amtider` now connect with TLS on port 16995 by default, and verify the certificate only when given `-C <cacert>`. Use `-P` to connect without TLS on port 16994 as before, for AMT that doesn't have TLS configured. AMT accepts only TLS from CSME 16.1 on. `amttool` no longer verifies certificates for HTTPS connections.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index e216d7d76c4e..fd80cea8b23d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -361,6 +361,8 @@
 
 - `zammad` has been updated to v7.2.2 to fix recent security issues. Because this version drops support for `elasticsearch` v7 and since v8 is not available in nixpkgs so far, running Zammad with Elasticsearch currently is not supported. See [#568263](https://github.com/NixOS/nixpkgs/pull/568263) for details.
 
+- `drasl` 4.0.0 has restructured its configuration options for user registration. See the [release notes](https://github.com/unmojang/drasl/blob/master/doc/release-notes.md#drasl-400) and review your `services.drasl.settings`.
+
 - The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting `services.mullvad-vpn.package` to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable `services.mullvad-vpn.gui.enable`. The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
 
 - The [`parsedmarc`](#module-services-parsedmarc) module has switched its default search engine from Elasticsearch to OpenSearch. The `services.parsedmarc.provision.elasticsearch` option has been replaced by [`services.parsedmarc.provision.opensearch`](#opt-services.parsedmarc.provision.opensearch).
diff --git a/nixos/modules/services/web-apps/drasl.nix b/nixos/modules/services/web-apps/drasl.nix
index 1c84da7f0a43..1a52faf72dc6 100644
--- a/nixos/modules/services/web-apps/drasl.nix
+++ b/nixos/modules/services/web-apps/drasl.nix
@@ -74,6 +74,30 @@ in
     };
   };
   config = lib.mkIf cfg.enable {
+    warnings =
+      let
+        s = cfg.settings;
+        oidcDepNames = map (e: e.Name or "<unnamed>") (
+          lib.filter (e: e ? RequireInvite) (s.RegistrationOIDC or [ ])
+        );
+      in
+      lib.optional (s ? ForwardSkins)
+        "services.drasl.settings.ForwardSkins is deprecated: set ForwardSkins on individual FallbackAPIServers instead."
+      ++
+        lib.optional (s ? AllowAddingDeletingPlayers)
+          "services.drasl.settings.AllowAddingDeletingPlayers is deprecated: now controlled by CreateNewPlayer.Allow and the presence of ImportExistingPlayer."
+      ++
+        lib.optional (s ? RegistrationNewPlayer)
+          "services.drasl.settings.RegistrationNewPlayer is deprecated: use RegistrationUsernamePassword.CreateNewPlayer and RegistrationOIDC.CreateNewPlayer."
+      ++
+        lib.optional (s ? RegistrationExistingPlayer)
+          "services.drasl.settings.RegistrationExistingPlayer is deprecated: use RegistrationUsernamePassword.ImportExistingPlayer and RegistrationOIDC.ImportExistingPlayer."
+      ++
+        lib.optional (s ? ImportExistingPlayer && !(lib.isList s.ImportExistingPlayer))
+          "services.drasl.settings.ImportExistingPlayer is using the deprecated single-table [ImportExistingPlayer] form. Use [[ImportExistingPlayer]] with FallbackAPIServerNickname, and define the API server in [[FallbackAPIServers]]."
+      ++
+        lib.optional (oidcDepNames != [ ])
+          "services.drasl.settings.RegistrationOIDC[].RequireInvite is deprecated for entries: ${lib.concatStringsSep ", " oidcDepNames}. Use RegistrationOIDC.CreateNewPlayer.RequireInvite and RegistrationOIDC.ImportExistingPlayer.RequireInvite.";
     assertions = [
       {
         assertion = lib.allUnique cfg.settings.RegistrationOIDC;
diff --git a/pkgs/by-name/dr/drasl/package.nix b/pkgs/by-name/dr/drasl/package.nix
index 6277aae2d512..601423953afc 100644
--- a/pkgs/by-name/dr/drasl/package.nix
+++ b/pkgs/by-name/dr/drasl/package.nix
@@ -10,13 +10,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "drasl";
-  version = "3.4.4";
+  version = "4.0.2";
 
   src = fetchFromGitHub {
     owner = "unmojang";
     repo = "drasl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GHwgN1yWf/xav2t03/09x/U0c6fRBDmEn0mDIv+V9ic=";
+    hash = "sha256-fkSprGAY6X7+8B3J44kDHWzEkw8eeA4bsQPt3nDrC9k=";
   };
 
   nativeBuildInputs = [
@@ -27,10 +27,10 @@ buildGoModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-L0y04zLgno5kKUACyokma8uk/fNY2mwdMwsq217SCqI=";
+    hash = "sha256-1aIP/EKKC8+uwl48Lkw6k+S5l9s8sbALTQXWkyw5N0E=";
   };
 
-  vendorHash = "sha256-4Rk59bnDFYpraoGvkBUW6Z5fiXUmm2RLwS1wxScWAMQ=";
+  vendorHash = "sha256-6MFH6Tj1XBIwiVkG/wmDe0KJ6E9E0iaxWl5UzCiz34k=";
 
   overrideModAttrs = oldAttrs: {
     nativeBuildInputs = lib.filter (drv: drv != npmHooks.npmConfigHook) oldAttrs.nativeBuildInputs;
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    description = "Yggdrasil-compatible API server for Minecraft";
+    description = "Alternative API server for Minecraft";
     homepage = "https://github.com/unmojang/drasl";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
