From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/espanso: replace activation script in test with tmpfiles
Date: Sun, 08 Feb 2026 21:46:23 +0000
Message-ID: <488501.patch.c048fa6eab59@nixpkgs.nixlore.dev>
In-Reply-To: <488501@nixpkgs.nixlore.dev>
References: <488501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488501/commits/c048fa6eab597a44acf379bf4c9a93b3d99d9d03
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/475305
---
 nixos/tests/espanso.nix | 64 ++++++++++++++++++++++-------------------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/nixos/tests/espanso.nix b/nixos/tests/espanso.nix
index eb4bc6f2020b..1634d9b0de37 100644
--- a/nixos/tests/espanso.nix
+++ b/nixos/tests/espanso.nix
@@ -13,37 +13,43 @@ let
             {
               imports = [ ./common/user-account.nix ];
               services.espanso.enable = true;
-              system.activationScripts.espanso-config = {
-                deps = [ "users" ];
-                text =
-                  let
-                    confdir = "${config.users.users.alice.home}/.config/espanso";
-                    espanso_conf =
-                      let
-                        settingsFormat = pkgs.formats.yaml { };
-                      in
-                      settingsFormat.generate "base.yaml" {
-                        matches = [
-                          {
-                            trigger = ":nixostest";
-                            replace = "My NixOS Test Passed!";
-                          }
-                        ];
-                      };
-                  in
-                  ''
-                    mkdir -p ${confdir}/{config,match}
-                    touch ${confdir}/config/default.yml
-                    cp ${espanso_conf} ${confdir}/match/base.yml
-                    chown -R ${config.users.users.alice.name} ${confdir}
-                  '';
-              };
+              systemd.tmpfiles.settings.espanso =
+                let
+                  confdir = "${config.users.users.alice.home}/.config/espanso";
+                  mode = "0755";
+                  user = config.users.users.alice.name;
+                  group = config.users.users.alice.group;
+                in
+                {
+                  "${config.users.users.alice.home}/.config".d = { inherit mode user group; };
+                  "${confdir}".d = { inherit mode user group; };
+                  "${confdir}/config".d = { inherit mode user group; };
+                  "${confdir}/match".d = { inherit mode user group; };
+                  "${confdir}/config/default.yml".f = {
+                    mode = "0644";
+                    inherit user group;
+                  };
+                  "${confdir}/match/base.yml".f = {
+                    mode = "0644";
+                    inherit user group;
+                    argument = lib.toJSON {
+                      matches = [
+                        {
+                          trigger = ":nixostest";
+                          replace = "My NixOS Test Passed!";
+                        }
+                      ];
+                    };
+                  };
+                };
             };
         in
-        lib.mkMerge [
-          base
-          conf
-        ];
+        {
+          imports = [
+            base
+            conf
+          ];
+        };
 
       enableOCR = true;
       testScript = ''
