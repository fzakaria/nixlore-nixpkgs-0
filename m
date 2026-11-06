From: =?utf-8?q?=C3=81lvaro_Castillo?= <sincorchetes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docker: make dockerd apply AppArmor profiles when security.apparmor.enable
Date: Fri, 06 Nov 2026 02:44:01 +0000
Message-ID: <583848.patch.2a602f60da1c@nixpkgs.nixlore.dev>
In-Reply-To: <583848@nixpkgs.nixlore.dev>
References: <583848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583848/commits/2a602f60da1c9288e94698cb15cc2f8721c3ce6e
X-GitHub-Login: sincorchetes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

containerd's apparmor.HostSupports(), used by dockerd to decide whether to
set process.apparmorProfile in the OCI spec, requires /sbin/apparmor_parser
to exist. NixOS has no /sbin, so dockerd silently never applied any AppArmor
profile: containers ran `unconfined` and `--security-opt apparmor=<missing>`
was accepted without error.

When security.apparmor.enable is set:
- add apparmor-parser to the docker service path
- symlink /sbin/apparmor_parser via tmpfiles
- provide /etc/apparmor.d/tunables/global (and apparmor-profiles in the
  include path), which moby checks for literally before including it in the
  generated docker-default profile; without it the profile fails to load
  with "Failed to find declaration for: @{HOMEDIRS}".

Add a NixOS test asserting a container is confined by docker-default.

Co-Authored-By: Claude Sonnet 5.5 <noreply@anthropic.com>
---
 nixos/modules/virtualisation/docker.nix | 26 +++++++++++++++++++++++++
 nixos/tests/docker.nix                  | 15 ++++++++++++++
 2 files changed, 41 insertions(+)

diff --git a/nixos/modules/virtualisation/docker.nix b/nixos/modules/virtualisation/docker.nix
index 26b9e9cbaf73..67d6fea3e07e 100644
--- a/nixos/modules/virtualisation/docker.nix
+++ b/nixos/modules/virtualisation/docker.nix
@@ -320,9 +320,35 @@ in
           pkgs.kmod
         ]
         ++ optional (cfg.storageDriver == "zfs") config.boot.zfs.package
+        ++ optional config.security.apparmor.enable pkgs.apparmor-parser
         ++ cfg.extraPackages;
       };
 
+      # containerd's `apparmor.HostSupports()` (used by dockerd to decide whether
+      # to set `process.apparmorProfile` in the OCI spec) requires
+      # `/sbin/apparmor_parser` to exist. NixOS has no /sbin, so without this
+      # dockerd silently never applies any AppArmor profile (containers stay
+      # `unconfined`, and `--security-opt apparmor=<nonexistent>` is accepted).
+      systemd.tmpfiles.settings."10-docker-apparmor" = mkIf config.security.apparmor.enable {
+        "/sbin".d = {
+          mode = "0755";
+          user = "root";
+          group = "root";
+        };
+        "/sbin/apparmor_parser"."L+".argument = "${pkgs.apparmor-parser}/bin/apparmor_parser";
+      };
+
+      # dockerd generates and loads its own `docker-default` profile with
+      # apparmor_parser. It only `#include <tunables/global>` when
+      # /etc/apparmor.d/tunables/global exists, and otherwise falls back to a
+      # definition that breaks <abstractions/base> (@{HOMEDIRS} not declared).
+      security.apparmor = mkIf config.security.apparmor.enable {
+        packages = [ pkgs.apparmor-profiles ];
+        includes."tunables/global" = ''
+          include "${pkgs.apparmor-profiles}/etc/apparmor.d/tunables/global"
+        '';
+      };
+
       systemd.sockets.docker = {
         description = "Docker Socket for the API";
         wantedBy = [ "sockets.target" ];
diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 4033ef3bb92e..4b97a322bdb0 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -4,6 +4,13 @@
   name = "docker";
 
   nodes = {
+    dockerApparmor =
+      { pkgs, ... }:
+      {
+        virtualisation.docker.enable = true;
+        security.apparmor.enable = true;
+      };
+
     docker =
       { pkgs, ... }:
       {
@@ -53,5 +60,13 @@
     docker.succeed("systemctl restart systemd-sysctl")
     docker.succeed("grep 1 /proc/sys/net/ipv4/conf/all/forwarding")
     docker.succeed("grep 1 /proc/sys/net/ipv4/conf/default/forwarding")
+
+    with subtest("containers are confined by the docker-default AppArmor profile"):
+        dockerApparmor.wait_for_unit("sockets.target")
+        dockerApparmor.succeed("tar cv --files-from /dev/null | docker import - scratchimg")
+        out = dockerApparmor.succeed(
+            "docker run --rm -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/cat /proc/self/attr/current"
+        )
+        assert "docker-default (enforce)" in out, f"container not confined: {out!r}"
   '';
 }
