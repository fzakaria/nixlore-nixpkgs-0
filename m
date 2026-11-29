From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 6.1.4 -> 6.2.1
Date: Sun, 29 Nov 2026 18:53:30 +0000
Message-ID: <595173.patch.a78e79bbd340@nixpkgs.nixlore.dev>
In-Reply-To: <595173@nixpkgs.nixlore.dev>
References: <595173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595173/commits/a78e79bbd340e39e8ce495567d07934740580bb7
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/podman-container-tools/podman/releases/tag/v6.2.0
Changelog: https://github.com/podman-container-tools/podman/releases/tag/v6.2.1
---
 .../modules/virtualisation/podman/default.nix | 41 ++++++++-----------
 nixos/tests/podman/default.nix                |  2 +-
 pkgs/by-name/po/podman/package.nix            | 12 +-----
 3 files changed, 20 insertions(+), 35 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index ef37f193c222..fd6472d8ceb8 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -314,14 +314,22 @@ in
       };
 
       systemd.services.podman.environment = config.networking.proxy.envVars;
-      systemd.sockets.podman.wantedBy = [ "sockets.target" ];
-      systemd.sockets.podman.socketConfig.SocketGroup = "podman";
-      # Podman does not support multiple sockets, as of podman 5.0.2, so we use
-      # a symlink. Unfortunately this does not let us use an alternate group,
-      # such as `docker`.
-      systemd.sockets.podman.socketConfig.Symlinks = lib.mkIf cfg.dockerSocket.enable [
-        "/run/docker.sock"
-      ];
+
+      systemd.sockets.podman = {
+        wantedBy = [ "sockets.target" ];
+        socketConfig = {
+          SocketGroup = "podman";
+          # Upstream defaults to 0700
+          DirectoryMode = "0755";
+
+          # Podman does not support multiple sockets, as of podman 5.0.2, so we use
+          # a symlink. Unfortunately this does not let us use an alternate group,
+          # such as `docker`.
+          Symlinks = lib.mkIf cfg.dockerSocket.enable [
+            "/run/docker.sock"
+          ];
+        };
+      };
 
       systemd.user.services.podman.environment = config.networking.proxy.envVars;
       systemd.user.sockets.podman.wantedBy = [ "sockets.target" ];
@@ -331,22 +339,7 @@ in
         RandomizedDelaySec = 1800;
       };
 
-      systemd.tmpfiles.packages = [
-        # The /run/podman rule interferes with our podman group, so we remove
-        # it and let the systemd socket logic take care of it.
-        (pkgs.runCommand "podman-tmpfiles-nixos"
-          {
-            package = cfg.package;
-            preferLocalBuild = true;
-          }
-          ''
-            mkdir -p $out/lib/tmpfiles.d/
-            grep -v 'D! /run/podman 0700 root root' \
-              <$package/lib/tmpfiles.d/podman.conf \
-              >$out/lib/tmpfiles.d/podman.conf
-          ''
-        )
-      ];
+      systemd.tmpfiles.packages = [ cfg.package ];
 
       users.groups.podman = { };
 
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 14dad1567d59..0849b290530b 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -116,7 +116,7 @@ import ../make-test-python.nix (
           out = rootful.fail(
               "podman run --runtime=runc -d --name=sleeping -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 10 2>&1"
           )
-          assert "default OCI runtime \"runc\" not found" in out, out
+          t.assertIn("no valid executable found for OCI runtime runc", out)
 
       with subtest("Run container as root with runc"):
           rootful_runc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 1ea96a60b0d8..a39f9af71a87 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -36,11 +36,10 @@
   writableTmpDirAsHomeHook,
   coreutils,
   runtimeShell,
-  fetchpatch,
 }:
 buildGoModule (finalAttrs: {
   pname = "podman";
-  version = "6.1.4";
+  version = "6.2.1";
 
   __structuredAttrs = true;
 
@@ -48,7 +47,7 @@ buildGoModule (finalAttrs: {
     owner = "podman-container-tools";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RTPxNoKRqFGDFEYHUwPbsNAAZqNfBXbetfphxrwn6eM=";
+    hash = "sha256-MERd0C+mzdw7BXK9b2yppe12CtwA7LhDGj05eMs0/NE=";
   };
 
   patches = [
@@ -58,13 +57,6 @@ buildGoModule (finalAttrs: {
 
     # we intentionally don't build and install the helper so we shouldn't display messages to users about it
     ./rm-podman-mac-helper-msg.patch
-    # Fix `podman completion` in the build sandbox
-    # https://github.com/podman-container-tools/podman/pull/29832
-    (fetchpatch {
-      name = "fix-podman-completion.patch";
-      url = "https://github.com/podman-container-tools/podman/commit/7cef788844bdaae01ca672a55698d40428644eb4.patch";
-      hash = "sha256-CAECXYRFyOF4aIc9qIZQceiz5vE/gFGyitjPI48IhYU=";
-    })
   ];
 
   vendorHash = null;
