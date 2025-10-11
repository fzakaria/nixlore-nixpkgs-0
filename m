From: "Jake Hillion" <jake@hillion.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: add copyResolvConf option
Date: Sat, 11 Oct 2025 12:21:37 +0000
Message-ID: <450979.patch.bf78057e1614@nixpkgs.nixlore.dev>
In-Reply-To: <450979@nixpkgs.nixlore.dev>
References: <450979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450979/commits/bf78057e16143ee3c0f3ba3b33fa935cf3152609
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index ce86487bbbc3..06b8ad074226 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -111,7 +111,9 @@ let
       "/nix/var/nix/profiles/per-container/$INSTANCE" \
       "/nix/var/nix/gcroots/per-container/$INSTANCE"
 
-    cp --remove-destination /etc/resolv.conf "$root/etc/resolv.conf"
+    if [ "$COPY_RESOLV_CONF" = 1 ]; then
+      cp --remove-destination /etc/resolv.conf "$root/etc/resolv.conf"
+    fi
 
     if [ -n "''${FLAKE-}" ] && [ ! -e "/nix/var/nix/profiles/per-container/$INSTANCE/system" ]; then
       # we create the etc/nixos-container config file, then if we utilize the update function, we can then build all the necessary system files for the container
@@ -690,6 +692,14 @@ in
                 '';
               };
 
+              copyResolvConf = mkOption {
+                type = types.bool;
+                default = true;
+                description = ''
+                  Whether to copy host /etc/resolv.conf into the container.
+                '';
+              };
+
               privateNetwork = mkOption {
                 type = types.bool;
                 default = false;
@@ -1088,6 +1098,7 @@ in
                 ${optionalString (cfg.flake != null) ''
                   FLAKE=${cfg.flake}
                 ''}
+                COPY_RESOLV_CONF=${if cfg.copyResolvConf then "1" else "0"}
                 ${optionalString cfg.privateNetwork ''
                   PRIVATE_NETWORK=1
                   ${optionalString (cfg.hostBridge != null) ''
