From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oci-containers: assert podman user's suitability
Date: Sun, 28 Jun 2026 18:06:05 +0000
Message-ID: <536388.patch.cc15077c2e04@nixpkgs.nixlore.dev>
In-Reply-To: <536388@nixpkgs.nixlore.dev>
References: <536388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536388/commits/cc15077c2e04d9c9e8c5f2f59ece36959ddbf7b6
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While technically one can create a podman oci-container for all users,
starting this container might fail with a more or less cryptic error
message. By asserting these, the user gets an early failure with a
readable error message.

In addition document this in the option description.

This would have saved me some time debugging my setup.
---
 .../modules/virtualisation/oci-containers.nix | 31 +++++++++++++++++--
 1 file changed, 28 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index d4033df032e2..e84ffdffb1e2 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -299,7 +299,11 @@ let
                   default = "root";
                   type = types.str;
                   description = ''
-                    The user under which the container should run.
+                    The user under which the container should run. It must met the following conditions:
+
+                     * The home directory must be created and be non empty.
+                     * The user must have configured sub UID and GID ranges. E.g. set the
+                       autoSubUidGidRange option to true for this user.
                   '';
                 };
               };
@@ -599,6 +603,13 @@ in
                 podman,
                 ...
               }:
+              let
+                podmanUserIsNotRoot = cfg.backend == "podman" && podman.user != "root";
+                podmanUserConfig = config.users.users.${podman.user};
+                podmanUserHasSubUidGidRanges =
+                  (podmanUserConfig.subUidRanges != [ ] && podmanUserConfig.subGidRanges != [ ])
+                  || podmanUserConfig.autoSubUidGidRange;
+              in
               [
                 {
                   assertion = imageFile == null || imageStream == null;
@@ -611,13 +622,27 @@ in
                 }
                 {
                   assertion =
-                    cfg.backend == "podman" && podman.sdnotify == "healthy" && podman.user != "root"
-                    -> config.users.users.${podman.user}.uid != null;
+                    podmanUserIsNotRoot -> podmanUserConfig.createHome && podmanUserConfig.home != "/var/empty";
+                  message = ''
+                    Starting the podman container ${name} as non "root", requires its running user
+                    ${podman.user} has a home directory.
+                  '';
+                }
+                {
+                  assertion = podmanUserIsNotRoot && podman.sdnotify == "healthy" -> podmanUserConfig.uid != null;
                   message = ''
                     Rootless container ${name} (with podman and sdnotify=healthy)
                     requires that its running user ${podman.user} has a statically specified uid.
                   '';
                 }
+                {
+                  assertion = podmanUserIsNotRoot -> podmanUserHasSubUidGidRanges;
+                  message = ''
+                    Rootless container ${name} (with podman) requires that its running user
+                    ${podman.user} has configured sub UID and GID ranges. E.g. set
+                    users.users.${podman.user}.autoSubUidGidRange to true.
+                  '';
+                }
               ];
           in
           concatMap (name: toAssertions name cfg.containers.${name}) (lib.attrNames cfg.containers);
