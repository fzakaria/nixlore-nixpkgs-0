From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: fix leftover docbook links
Date: Sat, 13 Jun 2026 21:18:52 +0000
Message-ID: <531477.patch.6c0cb2defd53@nixpkgs.nixlore.dev>
In-Reply-To: <531477@nixpkgs.nixlore.dev>
References: <531477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531477/commits/6c0cb2defd53d98665f0feb5cd90af73f9385c20
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/settings-options.section.md   |  4 +-
 nixos/doc/manual/redirects.json               |  3 ++
 nixos/modules/services/backup/duplicati.nix   |  4 +-
 nixos/modules/services/networking/onedrive.md | 39 +++++++++++++++++++
 .../modules/services/networking/onedrive.nix  |  6 +--
 nixos/modules/services/networking/veilid.nix  |  2 +-
 nixos/modules/services/web-apps/agorakit.nix  |  6 +--
 nixos/modules/services/web-apps/hatsu.nix     |  2 +-
 nixos/modules/services/web-apps/monica.nix    |  6 +--
 nixos/modules/services/web-apps/rutorrent.nix | 14 +++----
 pkgs/by-name/ma/macfuse-stubs/package.nix     | 11 ++----
 pkgs/stdenv/generic/problems.nix              |  2 +-
 12 files changed, 66 insertions(+), 33 deletions(-)
 create mode 100644 nixos/modules/services/networking/onedrive.md

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index f3257a56d71b..dcc7bb9caed0 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -553,7 +553,7 @@ in
       default = { };
       description = ''
         Configuration for foo, see
-        <link xlink:href="https://example.com/docs/foo"/>
+        <https://example.com/docs/foo/>
         for supported settings.
       '';
     };
@@ -628,7 +628,7 @@ up in the manual.
     default = { };
     description = ''
       Configuration for Foo, see
-      <link xlink:href="https://example.com/docs/foo"/>
+      <https://example.com/docs/foo>
       for supported values.
     '';
   };
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 264b17c856e8..fa6f1989ba71 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -101,6 +101,9 @@
   "module-services-mautrix-discord-troubleshooting": [
     "index.html#module-services-mautrix-discord-troubleshooting"
   ],
+  "module-services-onedrive": [
+    "index.html#module-services-onedrive"
+  ],
   "module-services-tandoor-recipes-migrating-media-option-move": [
     "index.html#module-services-tandoor-recipes-migrating-media-option-move",
     "index.html#module-services-tandoor-recipes-migrating-media-option-1"
diff --git a/nixos/modules/services/backup/duplicati.nix b/nixos/modules/services/backup/duplicati.nix
index b69510f0aecb..7ee92591d35a 100644
--- a/nixos/modules/services/backup/duplicati.nix
+++ b/nixos/modules/services/backup/duplicati.nix
@@ -72,7 +72,7 @@ in
           Each line in this option should be of the format --option=value.
           The options in this file take precedence over the options provided
           through command line arguments.
-          <link xlink:href="https://duplicati.readthedocs.io/en/latest/06-advanced-options/#parameters-file">Duplicati docs: parameters-file</link>
+          [Duplicati docs: parameters-file](https://duplicati.readthedocs.io/en/latest/06-advanced-options/#parameters-file)
         '';
       };
 
@@ -85,7 +85,7 @@ in
           Each line in the file option should be of the format --option=value.
           The options in this file take precedence over the options provided
           through command line arguments.
-          <link xlink:href="https://duplicati.readthedocs.io/en/latest/06-advanced-options/#parameters-file">Duplicati docs: parameters-file</link>
+          [Duplicati docs: parameters-file](https://duplicati.readthedocs.io/en/latest/06-advanced-options/#parameters-file)
         '';
       };
     };
diff --git a/nixos/modules/services/networking/onedrive.md b/nixos/modules/services/networking/onedrive.md
new file mode 100644
index 000000000000..2a114230c85f
--- /dev/null
+++ b/nixos/modules/services/networking/onedrive.md
@@ -0,0 +1,39 @@
+# Microsoft OneDrive {#module-services-onedrive}
+
+Microsoft Onedrive is a popular cloud file-hosting service, used by 85%
+of Fortune 500 companies. NixOS uses a popular OneDrive client for Linux
+maintained by github user abraunegg. The Linux client is excellent and
+allows customization of which files or paths to download, not much
+unlike the default Windows OneDrive client by Microsoft itself. The
+client allows syncing with multiple onedrive accounts at the same time,
+of any type- OneDrive personal, OneDrive business, Office365 and
+Sharepoint libraries, without any additional charge.
+
+For more information, guides and documentation, see <https://abraunegg.github.io/>.
+
+To enable OneDrive support, add the following to your
+`configuration.nix`: {option}`services.onedrive.enable` = true;
+
+This installs the `onedrive` package and a service `onedriveLauncher`
+which will instantiate a `onedrive` service for all your OneDrive
+accounts. Follow the steps in documentation of the onedrive client to
+setup your accounts. To use the service with multiple accounts, create a
+file named `onedrive-launcher` in `~/.config` and add the filename of
+the config directory, relative to `~/.config`. For example, if you have
+two OneDrive accounts with configs in `~/.config/onedrive_bob_work` and
+`~/.config/onedrive_bob_personal`, add the following lines:
+
+```
+onedrive_bob_work
+# Not in use:
+# onedrive_bob_office365
+onedrive_bob_personal
+```
+
+No such file needs to be created if you are using only a single OneDrive
+account with config in the default location `~/.config/onedrive`, in the
+absence of `~/.config/onedrive-launcher`, only a single service is
+instantiated, with default config path.
+
+If you wish to use a custom OneDrive package, say from another channel,
+add the following line: {option}`services.onedrive.package` = pkgs.unstable.onedrive;
diff --git a/nixos/modules/services/networking/onedrive.nix b/nixos/modules/services/networking/onedrive.nix
index f7d1f0d0de5c..b466f4db5918 100644
--- a/nixos/modules/services/networking/onedrive.nix
+++ b/nixos/modules/services/networking/onedrive.nix
@@ -23,17 +23,13 @@ let
 
 in
 {
-  ### Documentation
-  # meta.doc = ./onedrive.xml;
-
-  ### Interface
+  meta.doc = ./onedrive.md;
 
   options.services.onedrive = {
     enable = lib.mkEnableOption "OneDrive service";
 
     package = lib.mkPackageOption pkgs "onedrive" { };
   };
-  ### Implementation
 
   config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
diff --git a/nixos/modules/services/networking/veilid.nix b/nixos/modules/services/networking/veilid.nix
index e270fe7c076c..78c9e7ed9a65 100644
--- a/nixos/modules/services/networking/veilid.nix
+++ b/nixos/modules/services/networking/veilid.nix
@@ -92,7 +92,7 @@ in
     settings = mkOption {
       description = ''
         Build veilid-server.conf with nix expression.
-        Check <link xlink:href="https://veilid.gitlab.io/developer-book/admin/config.html#configuration-keys">Configuration Keys</link>.
+        Check [Configuration Keys](https://veilid.gitlab.io/developer-book/admin/config.html#configuration-keys).
       '';
       type = types.submodule {
         freeformType = settingsFormat.type;
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 84bda144718f..24bce060da33 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -272,15 +272,15 @@ in
         Agorakit configuration options to set in the
         <filename>.env</filename> file.
 
-        Refer to <link xlink:href="https://github.com/agorakit/agorakit"/>
+        Refer to <https://github.com/agorakit/agorakit>
         for details on supported values.
 
         Settings containing secret data should be set to an attribute
-        set containing the attribute <literal>_secret</literal> - a
+        set containing the attribute `_secret` - a
         string pointing to a file containing the value the option
         should be set to. See the example to get a better picture of
         this: in the resulting <filename>.env</filename> file, the
-        <literal>OIDC_CLIENT_SECRET</literal> key will be set to the
+        `OIDC_CLIENT_SECRET` key will be set to the
         contents of the <filename>/run/keys/oidc_secret</filename>
         file.
       '';
diff --git a/nixos/modules/services/web-apps/hatsu.nix b/nixos/modules/services/web-apps/hatsu.nix
index 093ae150cfdc..fb83dfa8bc03 100644
--- a/nixos/modules/services/web-apps/hatsu.nix
+++ b/nixos/modules/services/web-apps/hatsu.nix
@@ -66,7 +66,7 @@ in
 
       description = ''
         Configuration for Hatsu, see
-        <link xlink:href="https://hatsu.cli.rs/admins/environments.html"/>
+        <https://hatsu.cli.rs/admins/environments.html>
         for supported values.
       '';
     };
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 2b0b1976422f..43bc381176db 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -274,15 +274,15 @@ in
         monica configuration options to set in the
         <filename>.env</filename> file.
 
-        Refer to <link xlink:href="https://github.com/monicahq/monica"/>
+        Refer to <https://github.com/monicahq/monica>
         for details on supported values.
 
         Settings containing secret data should be set to an attribute
-        set containing the attribute <literal>_secret</literal> - a
+        set containing the attribute `_secret` - a
         string pointing to a file containing the value the option
         should be set to. See the example to get a better picture of
         this: in the resulting <filename>.env</filename> file, the
-        <literal>OIDC_CLIENT_SECRET</literal> key will be set to the
+        `OIDC_CLIENT_SECRET` key will be set to the
         contents of the <filename>/run/keys/oidc_secret</filename>
         file.
       '';
diff --git a/nixos/modules/services/web-apps/rutorrent.nix b/nixos/modules/services/web-apps/rutorrent.nix
index 82684f884980..c27f22324d3c 100644
--- a/nixos/modules/services/web-apps/rutorrent.nix
+++ b/nixos/modules/services/web-apps/rutorrent.nix
@@ -75,8 +75,8 @@ in
         default = [ "httprpc" ];
         example = literalExpression ''[ "httprpc" "data" "diskspace" "edit" "erasedata" "theme" "trafic" ]'';
         description = ''
-          List of plugins to enable. See the list of <link xlink:href="https://github.com/Novik/ruTorrent/wiki/Plugins#currently-there-are-the-following-plugins">available plugins</link>. Note: the <literal>unpack</literal> plugin needs the nonfree <literal>unrar</literal> package.
-          You need to either enable one of the <literal>rpc</literal> or <literal>httprpc</literal> plugin or enable the <xref linkend="opt-services.rutorrent.nginx.exposeInsecureRPC2mount"/> option.
+          List of plugins to enable. See the list of [available plugins](https://github.com/Novik/ruTorrent/wiki/Plugins#currently-there-are-the-following-plugins). Note: the `unpack` plugin needs the nonfree `unrar` package.
+          You need to either enable one of the `rpc` or `httprpc` plugin or enable the {option}`services.rutorrent.nginx.exposeInsecureRPC2mount` option.
         '';
       };
 
@@ -97,7 +97,7 @@ in
           "pm.max_requests" = 500;
         };
         description = ''
-          Options for ruTorrent's PHP pool. See the documentation on <literal>php-fpm.conf</literal> for details on configuration directives.
+          Options for ruTorrent's PHP pool. See the documentation on `php-fpm.conf` for details on configuration directives.
         '';
       };
 
@@ -107,8 +107,8 @@ in
           default = false;
           description = ''
             Whether to enable nginx virtual host management.
-            Further nginx configuration can be done by adapting <literal>services.nginx.virtualHosts.&lt;name&gt;</literal>.
-            See <xref linkend="opt-services.nginx.virtualHosts"/> for further information.
+            Further nginx configuration can be done by adapting `services.nginx.virtualHosts.<name>`.
+            See {option}`services.nginx.virtualHosts` for further information.
           '';
         };
 
@@ -116,8 +116,8 @@ in
           type = types.bool;
           default = false;
           description = ''
-            If you do not enable one of the <literal>rpc</literal> or <literal>httprpc</literal> plugins you need to expose an RPC mount through scgi using this option.
-            Warning: This allow to run arbitrary commands, as the rtorrent user, so make sure to use authentification. The simplest way would be to use the <literal>services.nginx.virtualHosts.&lt;name&gt;.basicAuth</literal> option.
+            If you do not enable one of the `rpc` or `httprpc` plugins you need to expose an RPC mount through scgi using this option.
+            Warning: This allow to run arbitrary commands, as the rtorrent user, so make sure to use authentication. The simplest way would be to use the {option}`services.nginx.virtualHosts.<name>.basicAuth` option.
           '';
         };
       };
diff --git a/pkgs/by-name/ma/macfuse-stubs/package.nix b/pkgs/by-name/ma/macfuse-stubs/package.nix
index fdd513bb1561..8a9889649eca 100644
--- a/pkgs/by-name/ma/macfuse-stubs/package.nix
+++ b/pkgs/by-name/ma/macfuse-stubs/package.nix
@@ -58,13 +58,14 @@ stdenv.mkDerivation rec {
     cp -R usr/local/include/fuse{,.h} $out/include
   '';
 
+  passthru.warning = meta.description;
+
   meta = {
     homepage = "https://osxfuse.github.io";
     description = "Build time stubs for FUSE on macOS";
     longDescription = ''
       macFUSE is required for this package to work on macOS. To install macFUSE,
-      use the installer from the <link xlink:href="https://osxfuse.github.io/">
-      project website</link>.
+      use the installer from the [project website](https://osxfuse.github.io/).
     '';
     platforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [ midchildan ];
@@ -76,10 +77,4 @@ stdenv.mkDerivation rec {
       lgpl2Plus # libfuse
     ];
   };
-
-  passthru.warning = ''
-    macFUSE is required for this package to work on macOS. To install macFUSE,
-    use the installer from the <link xlink:href="https://osxfuse.github.io/">
-    project website</link>.
-  '';
 }
diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
index 926075bd8229..eed4b244e4c2 100644
--- a/pkgs/stdenv/generic/problems.nix
+++ b/pkgs/stdenv/generic/problems.nix
@@ -158,7 +158,7 @@ rec {
 
           Package names are taken from `lib.getName`, which looks at the `pname` first and falls back to extracting the "pname" part from the `name` attribute.
 
-          See <link xlink:href="https://nixos.org/manual/nixpkgs/stable/#sec-ignore-problems">Installing packages with problems</link> in the NixOS manual.
+          See [Installing packages with problems](https://nixos.org/manual/nixpkgs/stable/#sec-ignore-problems) in the NixOS manual.
         '';
       };
 
