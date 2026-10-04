From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/radicle: use `cfg.package` to check config
Date: Sun, 04 Oct 2026 20:47:53 +0000
Message-ID: <570280.patch.d90dd7bace65@nixpkgs.nixlore.dev>
In-Reply-To: <570280@nixpkgs.nixlore.dev>
References: <570280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570280/commits/d90dd7bace65fa6719b9ea1290b39ddd236ac2c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98880fa6661d85f51d6b0e1ebf9026866359a534)
---
 nixos/modules/services/misc/radicle.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
index acd397d92e5c..c8728e75c056 100644
--- a/nixos/modules/services/misc/radicle.nix
+++ b/nixos/modules/services/misc/radicle.nix
@@ -21,6 +21,12 @@ let
     privateKeyPassphrase = "dev.radicle.node.passphrase";
   };
 
+  buildPackage =
+    if pkgs.stdenv.buildPlatform.canExecute pkgs.stdenv.hostPlatform then
+      cfg.package
+    else
+      pkgs.buildPackages.radicle-node;
+
   # Convenient wrapper to run `rad` in the namespaces of `radicle-node.service`
   rad-system = pkgs.writeShellScriptBin "rad-system" ''
     set -o allexport
@@ -203,7 +209,7 @@ in
               ln -s $out config.json
               install -D -m 644 /dev/stdin keys/radicle.pub <<<"ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIBgFMhajUng+Rjj/sCFXI9PzG8BQjru2n7JgUVF1Kbv5 snakeoil"
               export RAD_HOME=$PWD
-              ${lib.getExe' pkgs.buildPackages.radicle-node "rad"} config >/dev/null || {
+              ${lib.getExe' buildPackage "rad"} config >/dev/null || {
                 cat -n config.json
                 echo "Invalid config.json according to rad."
                 echo "Please double-check your services.radicle.settings (producing the config.json above),"
