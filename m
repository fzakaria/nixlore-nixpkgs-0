From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] podman: 6.1.4 -> 6.2.1
Date: Mon, 30 Nov 2026 09:46:41 +0000
Message-ID: <595483.patch.74a163c3fc1c@nixpkgs.nixlore.dev>
In-Reply-To: <595483@nixpkgs.nixlore.dev>
References: <595483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595483/commits/74a163c3fc1c7a98b7904d1abffa75f31b5e7aae
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/podman-container-tools/podman/releases/tag/v6.2.0
Changelog: https://github.com/podman-container-tools/podman/releases/tag/v6.2.1

(cherry picked from commit a78e79bbd340e39e8ce495567d07934740580bb7)
---
 .../modules/virtualisation/podman/default.nix | 41 ++++++++-----------
 pkgs/by-name/po/podman/package.nix            | 12 +-----
 2 files changed, 19 insertions(+), 34 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 5d8324dd5f34..daa6275de0d7 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -315,14 +315,22 @@ in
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
@@ -332,22 +340,7 @@ in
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
 
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index 083be6936eab..93733626a1f5 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -37,11 +37,10 @@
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
 
@@ -49,7 +48,7 @@ buildGoModule (finalAttrs: {
     owner = "podman-container-tools";
     repo = "podman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RTPxNoKRqFGDFEYHUwPbsNAAZqNfBXbetfphxrwn6eM=";
+    hash = "sha256-MERd0C+mzdw7BXK9b2yppe12CtwA7LhDGj05eMs0/NE=";
   };
 
   patches = [
@@ -59,13 +58,6 @@ buildGoModule (finalAttrs: {
 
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
