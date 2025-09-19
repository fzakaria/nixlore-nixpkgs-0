From: "MultisampledNight" <contact@multisamplednight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: add sharedDirectories.<name>.readOnly option
Date: Fri, 19 Sep 2025 04:10:11 +0000
Message-ID: <444210.patch.470efde4a4d0@nixpkgs.nixlore.dev>
In-Reply-To: <444210@nixpkgs.nixlore.dev>
References: <444210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444210/commits/470efde4a4d05feca8d655a332567179d9d3720d
X-GitHub-Login: MultisampledNight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To reduce bandwidth and/or enforce network isolation, a user may wish to
clone and update large repositories on the host. However, since those
repositories may still contain integral information, the user may *also*
desire to disallow the user to write to the repository.

This is exactly what this option solves, assuming that QEMU is used. A
practical application I had right now was for postmarketOS: Cloning [1]
takes rather long on my machine, I don't want to duplicate it for every
builder VM nor them to influence each other.

[1]: https://gitlab.postmarketos.org/postmarketOS/pmaports
---
 nixos/modules/virtualisation/qemu-vm.nix | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
index a35b9101c3d4..58b035a551df 100644
--- a/nixos/modules/virtualisation/qemu-vm.nix
+++ b/nixos/modules/virtualisation/qemu-vm.nix
@@ -311,7 +311,17 @@ let
           concatStringsSep " \\\n    " (
             mapAttrsToList (
               tag: share:
-              "-virtfs local,path=${share.source},security_model=${share.securityModel},mount_tag=${tag}"
+              "-virtfs ${
+                lib.concatStrings (
+                  lib.intersperse "," [
+                    "local"
+                    "path=${share.source}"
+                    "security_model=${share.securityModel}"
+                    "mount_tag=${tag}"
+                    "readonly=${if share.readOnly then "on" else "off"}"
+                  ]
+                )
+              }"
             ) config.virtualisation.sharedDirectories
           )
         } \
@@ -553,6 +563,14 @@ in
               - `none`: same as "passthrough" except the sever won't report failures if it fails to set file attributes like ownership
             '';
           };
+          options.readOnly = mkOption {
+            type = types.bool;
+            default = false;
+            description = ''
+              If the guest is disallowed from writing to the share.
+              The host is allowed to do so anyway, regardless of this setting.
+            '';
+          };
         }
       );
       default = { };
