From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nushell: add interactiveShellInit option
Date: Thu, 01 Oct 2026 08:48:07 +0000
Message-ID: <568943.patch.8f1a5acc5ec5@nixpkgs.nixlore.dev>
In-Reply-To: <568943@nixpkgs.nixlore.dev>
References: <568943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568943/commits/8f1a5acc5ec53fb9dbb9b62a3384c1a83167884f
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/modules/programs/nushell.nix | 16 +++++++++++++++-
 nixos/tests/nushell.nix            |  8 ++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/nushell.nix b/nixos/modules/programs/nushell.nix
index a588ef71a71d..a2166ae358f6 100644
--- a/nixos/modules/programs/nushell.nix
+++ b/nixos/modules/programs/nushell.nix
@@ -43,6 +43,17 @@ in
         Set this to override the generated script(s).
       '';
     };
+
+    interactiveShellInit = lib.mkOption {
+      type = lib.types.lines;
+      default = "";
+      description = ''
+        Shell script code called during interactive nushell initialisation.
+
+        It is installed as a vendor autoload script, so it runs after the
+        user's `config.nu` and before their own autoload directories.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -58,7 +69,10 @@ in
       cfg.package
     ]
     ++ cfg.plugins
-    ++ cfg.autoloads;
+    ++ cfg.autoloads
+    ++ lib.optional (cfg.interactiveShellInit != "") (
+      pkgs.writeTextDir "share/nushell/vendor/autoload/60-nixos-interactive-shell-init.nu" cfg.interactiveShellInit
+    );
 
     environment.pathsToLink = [ "/share/nushell" ];
   };
diff --git a/nixos/tests/nushell.nix b/nixos/tests/nushell.nix
index 1ea2c62ad9f7..756c47440053 100644
--- a/nixos/tests/nushell.nix
+++ b/nixos/tests/nushell.nix
@@ -10,6 +10,9 @@
         formats
         query
       ];
+      interactiveShellInit = ''
+        $env.NIXOS_SHELL_INIT_TEST = "loaded"
+      '';
     };
 
     users.users.test = {
@@ -49,6 +52,11 @@
         assert "formats" in output, f"formats plugin not loaded in interactive session:\n{output}"
         assert "query" in output, f"query plugin not loaded in interactive session:\n{output}"
 
+    with subtest("interactive shell runs interactiveShellInit"):
+        machine.send_chars("$env.NIXOS_SHELL_INIT_TEST | save -f /tmp/init.txt\n")
+        machine.sleep(2)
+        machine.succeed("grep -x loaded /tmp/init.txt")
+
     with subtest("non-interactive invocation finds plugins via the registry"):
         # The first interactive launch should have registered the plugins via
         # `plugin add`, making them available for non-interactive shells.
