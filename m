From: "Jonathan GAYVALLET" <jonathan.mael.gayvallet@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dockerTools: fix failing `etc` test case
Date: Sun, 12 Apr 2026 16:50:05 +0000
Message-ID: <509308.patch.23f0f8cacf3d@nixpkgs.nixlore.dev>
In-Reply-To: <509308@nixpkgs.nixlore.dev>
References: <509308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509308/commits/23f0f8cacf3d8d6b8beb09ce7f994ed39b51d68d
X-GitHub-Login: Meallia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/examples.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/docker/examples.nix b/pkgs/build-support/docker/examples.nix
index d2ff74ded00b..fbfec4467b3d 100644
--- a/pkgs/build-support/docker/examples.nix
+++ b/pkgs/build-support/docker/examples.nix
@@ -803,6 +803,10 @@ rec {
           }
         )
       );
+      etcCmd = pkgs.writeScript "etc-cmd" ''
+        #!${pkgs.busybox}/bin/sh
+        ${pkgs.busybox}/bin/cat /etc/some-config-file
+      '';
     in
     pkgs.dockerTools.streamLayeredImage {
       name = "etc";
@@ -812,10 +816,7 @@ rec {
         mkdir -p /etc
         ${nixosCore.config.system.build.etcActivationCommands}
       '';
-      config.Cmd = pkgs.writeScript "etc-cmd" ''
-        #!${pkgs.busybox}/bin/sh
-        ${pkgs.busybox}/bin/cat /etc/some-config-file
-      '';
+      config.Cmd = [ etcCmd ];
     };
 
   # Example export of the bash image
