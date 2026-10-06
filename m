From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/sshd: default UsePAM to null when PAM isn't built-in
Date: Tue, 06 Oct 2026 18:54:05 +0000
Message-ID: <570978.patch.9dac5c25c16c@nixpkgs.nixlore.dev>
In-Reply-To: <570978@nixpkgs.nixlore.dev>
References: <570978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570978/commits/9dac5c25c16c955fa8388e1ff7014fcb217b35b2
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 12 +++++++++++-
 nixos/tests/openssh.nix                        |  3 ---
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 72702b605f3d..51a25c792edb 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -524,8 +524,14 @@ in
                 '';
               };
               UsePAM = lib.mkEnableOption "PAM authentication" // {
-                default = true;
                 type = lib.types.nullOr lib.types.bool;
+                default = if config.services.openssh.package.withPAM then true else null;
+                defaultText = ''
+                  if config.services.openssh.package.withPAM then
+                    true
+                  else
+                    null;
+                '';
               };
               UseDns = lib.mkOption {
                 type = lib.types.nullOr lib.types.bool;
@@ -953,6 +959,10 @@ in
             -> cfgc.package.withKerberos;
           message = "cannot enable GSSAPI authentication without using a package with Kerberos support";
         }
+        {
+          assertion = cfg.settings.UsePAM == true -> cfg.package.withPAM;
+          message = "cannot enable PAM without using a package with PAM support";
+        }
         (
           let
             duplicates =
diff --git a/nixos/tests/openssh.nix b/nixos/tests/openssh.nix
index c6b2f6d707d6..6e9ed398d3ef 100644
--- a/nixos/tests/openssh.nix
+++ b/nixos/tests/openssh.nix
@@ -254,9 +254,6 @@ in
           package = pkgs.opensshPackages.openssh.override {
             withPAM = false;
           };
-          settings = {
-            UsePAM = null;
-          };
         };
         users.users.root.openssh.authorizedKeys.keys = [
           snakeOilPublicKey
