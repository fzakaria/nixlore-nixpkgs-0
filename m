From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/virtualisation/podman: fix account-utils edge-case
Date: Sat, 21 Nov 2026 15:36:03 +0000
Message-ID: <591360.patch.d0d7d43384e4@nixpkgs.nixlore.dev>
In-Reply-To: <591360@nixpkgs.nixlore.dev>
References: <591360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591360/commits/d0d7d43384e4d701b50bd0e2a4e8b591c6f8f5e0
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a Podman API client (e.g. Docker Client) spawns a rootless container via the system service,
it fails to find newuidmap/newgidmap because on an account-utils enabled system these are not in /run/wrappers.

This doesn't happen when podman is ran from a regular user shell because newuidmap and newgidmap are in PATH there.
---
 nixos/modules/virtualisation/podman/default.nix | 7 ++++++-
 nixos/tests/all-tests.nix                       | 4 ++++
 pkgs/by-name/po/podman/package.nix              | 1 +
 3 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index fd6472d8ceb8..3fca7098e901 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -178,7 +178,12 @@ in
             extraPackages =
               cfg.extraPackages
               ++ [
-                "/run/wrappers" # setuid shadow
+                (
+                  if config.security.account-utils.enable then
+                    config.security.account-utils.package # non-suid newuidmap/newgidmap
+                  else
+                    "/run/wrappers" # setuid shadow
+                )
                 config.systemd.package # To allow systemd-based container healthchecks
               ]
               ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4a264f802be2..7618abf947ed 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1513,6 +1513,10 @@ in
   podman = runTest ./podman/default.nix;
   podman-dns = runTest ./podman/dns.nix;
   podman-tls-ghostunnel = runTest ./podman/tls-ghostunnel.nix;
+  podman-with-account-utils = runTest {
+    imports = [ ./podman/default.nix ];
+    defaults.security.account-utils.enable = true;
+  };
   polaris = runTest ./polaris.nix;
   pomerium = handleTestOn [ "x86_64-linux" ] ./pomerium.nix { };
   portmaster = runTest ./portmaster.nix;
diff --git a/pkgs/by-name/po/podman/package.nix b/pkgs/by-name/po/podman/package.nix
index a39f9af71a87..85a71514f64a 100644
--- a/pkgs/by-name/po/podman/package.nix
+++ b/pkgs/by-name/po/podman/package.nix
@@ -151,6 +151,7 @@ buildGoModule (finalAttrs: {
       # related modules
       inherit (nixosTests)
         podman
+        podman-with-account-utils
         podman-dns
         podman-tls-ghostunnel
         ;
