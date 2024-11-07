From: "ssoss" <skyler.soss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/restic: shell completion for wrapper scripts
Date: Thu, 07 Nov 2024 21:19:59 +0000
Message-ID: <354329.patch.8ca928074aa3@nixpkgs.nixlore.dev>
In-Reply-To: <354329@nixpkgs.nixlore.dev>
References: <354329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354329/commits/8ca928074aa30a898164a807ea7bf3258198d105
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/restic.nix | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
index 0fb601cce589..5c903d5c5c71 100644
--- a/nixos/modules/services/backup/restic.nix
+++ b/nixos/modules/services/backup/restic.nix
@@ -401,7 +401,10 @@ in
     environment.systemPackages = lib.mapAttrsToList (name: backup: let
       extraOptions = lib.concatMapStrings (arg: " -o ${arg}") backup.extraOptions;
       resticCmd = "${backup.package}/bin/restic${extraOptions}";
-    in pkgs.writeShellScriptBin "restic-${name}" ''
+    in pkgs.runCommand "restic-${name}" ''
+      mkdir -p $out/{bin,share/bash-completion/completions}
+
+      cat <<'EOF' > $out/bin/restic-${name}
       set -a  # automatically export variables
       ${lib.optionalString (backup.environmentFile != null) "source ${backup.environmentFile}"}
       # set same environment variables as the systemd service
@@ -412,7 +415,22 @@ in
       ]}
       PATH=${config.systemd.services."restic-backups-${name}".environment.PATH}:$PATH
 
-      exec ${resticCmd} $@
+      exec ${resticCmd} "$@"
+      EOF
+
+      chmod +x $out/bin/restic-${name}
+
+      sed 's:__start_restic restic:__start_restic restic-${name}:' \
+        ${backup.package}/share/bash-completion/completions/restic.bash \
+        > $out/share/bash-completion/completions/restic-${name}.bash
+
+      sed 's:compdef _restic restic:compdef _restic restic-${name}:' \
+        ${backup.package}/share/zsh/site-functions/_restic \
+        > $out/share/zsh/site-functions/_restic-${name}
+
+      sed 's:\(complete \(-k \)\?-c restic\):\1-${name}:;s:"restic:"restic-${name}:' \
+        ${backup.package}/share/fish/vendor_completions.d/restic.fish \
+        > $out/share/fish/vendor_completions.d/restic-${name}.fish \
     '') (lib.filterAttrs (_: v: v.createWrapper) config.services.restic.backups);
   };
 }
