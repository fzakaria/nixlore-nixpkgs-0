From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/zsh: add options for compinit dump file
Date: Fri, 28 Aug 2026 01:58:35 +0000
Message-ID: <557224.patch.35fef3057396@nixpkgs.nixlore.dev>
In-Reply-To: <557224@nixpkgs.nixlore.dev>
References: <557224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557224/commits/35fef30573961fd06b5998eb39584dd56009599c
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zsh/zsh.nix | 28 +++++++++++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/zsh/zsh.nix b/nixos/modules/programs/zsh/zsh.nix
index 10313bd5731a..02a1c3a21a71 100644
--- a/nixos/modules/programs/zsh/zsh.nix
+++ b/nixos/modules/programs/zsh/zsh.nix
@@ -21,6 +21,12 @@ let
     )
   );
 
+  compInitArgs =
+    if cfg.disableCompInitDumpFile then
+      " -D"
+    else
+      lib.optionalString (cfg.compInitDumpFile != null) " -d \"${cfg.compInitDumpFile}\"";
+
   zshStartupNotes = ''
     # Note that generated /etc/zprofile and /etc/zshrc files do a lot of
     # non-standard setup to make zsh usable with no configuration by default.
@@ -169,6 +175,26 @@ in
         type = lib.types.bool;
       };
 
+      compInitDumpFile = lib.mkOption {
+        default = null;
+        example = "$XDG_CACHE_HOME/zsh/zcompdump";
+        description = ''
+          Path passed to {command}`compinit` with the
+          `-d` option to set the completion dump file location.
+          If unset, `compinit` uses its default dump file.
+        '';
+        type = lib.types.nullOr lib.types.str;
+      };
+
+      disableCompInitDumpFile = lib.mkOption {
+        default = false;
+        description = ''
+          Disable reading and writing the completion dump file
+          by passing the `-D` option to {command}`compinit`.
+        '';
+        type = lib.types.bool;
+      };
+
       enableLsColors = lib.mkOption {
         default = true;
         description = ''
@@ -265,7 +291,7 @@ in
 
       ${lib.optionalString cfg.enableGlobalCompInit ''
         # Enable autocompletion.
-        autoload -U compinit && compinit
+        autoload -U compinit && compinit${compInitArgs}
       ''}
 
       ${lib.optionalString cfg.enableBashCompletion ''
