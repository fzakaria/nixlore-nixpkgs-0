From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/virtualisation/podman: fix broken evaluation
Date: Fri, 12 Dec 2025 22:22:49 +0000
Message-ID: <470269.patch.ba9b7354aabd@nixpkgs.nixlore.dev>
In-Reply-To: <470269@nixpkgs.nixlore.dev>
References: <470269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470269/commits/ba9b7354aabd04fd4d78481ff1c82b779c7829b5
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The following error occurs when building:

error: A definition for option `environment.systemPackages."[definition 8-entry 2]"' is not of type `package'. Definition values:
  - In `/nix/store/dgp9wmspgm6zhl66f0c81rvg3v7wwbsb-source/nixos/modules/virtualisation/podman/default.nix':
    ''
      /nix/store/yyspp8pf5fhpx17wb2ndrhdd7y5kqb4g-podman-docker-compat-5.7.0export HOME=$(mktemp -d) # work around `docker <cmd>`
        installShellCompletion --cmd docker \
          --bash <($out/bin/docker completion bash) \
          --zsh <($out/bin/docker completion zsh) \

- This error occurs because the string is being concatenated to the output
  of the function evaluation of `pkgs.runCommand` instead of being
  concatenated to the string input of the function.

- Tested locally and the build works again.

(cherry picked from commit 4bf849b1f3e6a266b618d95cfa6eedae8ac7ae2e)
---
 .../modules/virtualisation/podman/default.nix | 36 ++++++++++---------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
index 5f01142b4a13..df5d3e27acfb 100644
--- a/nixos/modules/virtualisation/podman/default.nix
+++ b/nixos/modules/virtualisation/podman/default.nix
@@ -24,23 +24,25 @@ let
         inherit (cfg.package) meta;
         preferLocalBuild = true;
       }
-      ''
-        mkdir -p $out/bin
-        ln -s ${cfg.package}/bin/podman $out/bin/docker
-
-        mkdir -p $man/share/man/man1
-        for f in ${cfg.package.man}/share/man/man1/*; do
-          basename=$(basename $f | sed s/podman/docker/g)
-          ln -s $f $man/share/man/man1/$basename
-        done
-      ''
-    + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      export HOME=$(mktemp -d) # work around `docker <cmd>`
-      installShellCompletion --cmd docker \
-        --bash <($out/bin/docker completion bash) \
-        --zsh <($out/bin/docker completion zsh) \
-        --fish <($out/bin/docker completion fish)
-    '';
+      (
+        ''
+          mkdir -p $out/bin
+          ln -s ${cfg.package}/bin/podman $out/bin/docker
+
+          mkdir -p $man/share/man/man1
+          for f in ${cfg.package.man}/share/man/man1/*; do
+            basename=$(basename $f | sed s/podman/docker/g)
+            ln -s $f $man/share/man/man1/$basename
+          done
+        ''
+        + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+          export HOME=$(mktemp -d) # work around `docker <cmd>`
+          installShellCompletion --cmd docker \
+            --bash <($out/bin/docker completion bash) \
+            --zsh <($out/bin/docker completion zsh) \
+            --fish <($out/bin/docker completion fish)
+        ''
+      );
 
 in
 {
