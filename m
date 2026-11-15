From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pelican-wings: add containerBackend option
Date: Sun, 15 Nov 2026 15:13:43 +0000
Message-ID: <588632.patch.a03cb1a11090@nixpkgs.nixlore.dev>
In-Reply-To: <588632@nixpkgs.nixlore.dev>
References: <588632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588632/commits/a03cb1a11090a466a7387081db7cf263190e168b
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/redirects.json               |  3 ++
 nixos/modules/services/misc/pelican-wings.md  | 11 ++++++
 nixos/modules/services/misc/pelican-wings.nix | 37 +++++++++++++++++--
 3 files changed, 48 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index bd0de6396924..94df8755b95d 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1013,6 +1013,9 @@
   "module-pelican-wings-setup": [
     "index.html#module-pelican-wings-setup"
   ],
+  "module-pelican-wings-podman": [
+    "index.html#module-pelican-wings-podman"
+  ],
   "module-pelican-wings-traefik": [
     "index.html#module-pelican-wings-traefik"
   ],
diff --git a/nixos/modules/services/misc/pelican-wings.md b/nixos/modules/services/misc/pelican-wings.md
index 85068ef5147d..9c762c839642 100644
--- a/nixos/modules/services/misc/pelican-wings.md
+++ b/nixos/modules/services/misc/pelican-wings.md
@@ -34,6 +34,17 @@ a YAML configuration file, which you only need the `uuid`, `token` and `token_id
 
 The `secretConfigurationFile` option has to be set to the absolute path of a file that exists. Please use a [proper secret management scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes) to provide it.
 
+## Using Podman instead of Docker {#module-pelican-wings-podman}
+
+To use Podman instead of Docker as container backend you can simply change [](#opt-services.pelican-wings.containerBackend) to `"podman"`.
+
+:::note
+If you do so, keep the OOM killer enabled on every server.
+Podman uses cgroup v2, which can't disable it, so a server with the OOM killer disabled fails to install or start with cannot disable OOM killer with cgroupv2.
+:::
+
+More information to this topic can be found [here](https://pelican.dev/docs/wings/optional-config#running-on-podman).
+
 ## Using traefik as a reverse proxy {#module-pelican-wings-traefik}
 
 To run Wings in production, you should configure a reverse proxy. For example, this could look like this if you're using Traefik:
diff --git a/nixos/modules/services/misc/pelican-wings.nix b/nixos/modules/services/misc/pelican-wings.nix
index cd66f10868aa..7c8a93736e1a 100644
--- a/nixos/modules/services/misc/pelican-wings.nix
+++ b/nixos/modules/services/misc/pelican-wings.nix
@@ -16,7 +16,10 @@ let
     recursiveUpdate
     maintainers
     getExe
+    optionalAttrs
     ;
+
+  isDocker = cfg.containerBackend == "docker";
 in
 {
   options.services.pelican-wings = {
@@ -37,6 +40,21 @@ in
       description = "the domain to run Wings on. Must be reachable from the panel and from all clients accessing the panel";
     };
 
+    containerBackend = mkOption {
+      type = types.enum [
+        "docker"
+        "podman"
+      ];
+      default = "docker";
+      description = ''
+        Select the container backend you want to use.
+
+        If you using `"podman"` Keep the OOM killer enabled on every server.
+        Podman uses cgroup v2, which can't disable it, so a server with the OOM killer disabled fails to install or start with cannot disable OOM killer with cgroupv2.
+        More information [here](https://pelican.dev/docs/wings/optional-config#running-on-podman).
+      '';
+    };
+
     configuration = mkOption {
       type = types.attrs;
       default = { };
@@ -51,7 +69,14 @@ in
   };
 
   config = mkIf cfg.enable {
-    virtualisation.docker.enable = mkDefault true;
+    virtualisation = {
+      docker.enable = mkIf isDocker (mkDefault true);
+
+      podman = mkIf (!isDocker) {
+        enable = mkDefault true;
+        dockerSocket.enable = true;
+      };
+    };
 
     systemd = {
       services.pelican-wings =
@@ -59,15 +84,21 @@ in
           autoConfig = {
             system.sftp.bind_port = 2022;
             api.port = cfg.apiPort;
+          }
+          // optionalAttrs (!isDocker) {
+            # Required according to https://pelican.dev/docs/wings/optional-config#running-on-podman
+            system.tmp_directory = "/var/lib/pelican/tmp";
+            docker.log_config.type = "k8s-file";
           };
           storeConfig = (pkgs.formats.yaml { }).generate "wings-config.yml" (
             recursiveUpdate autoConfig cfg.configuration
           );
+          containerService = if isDocker then "docker.service" else "podman.socket";
         in
         {
           description = "Pelican Wings Daemon";
-          after = [ "docker.socket" ];
-          requires = [ "docker.socket" ];
+          after = [ containerService ];
+          requires = [ containerService ];
           wantedBy = [ "multi-user.target" ];
 
           path = with pkgs; [
