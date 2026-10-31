From: "Diamo" <github.gangly602@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add option to use generic terminal name in nautilus-open-any-terminal
Date: Sat, 31 Oct 2026 00:17:41 +0000
Message-ID: <581198.patch.181fec67cdf8@nixpkgs.nixlore.dev>
In-Reply-To: <581198@nixpkgs.nixlore.dev>
References: <581198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581198/commits/181fec67cdf828295fdbffd6f8e6c4e5c5ad14cd
X-GitHub-Login: diamo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../programs/nautilus-open-any-terminal.nix       | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
index 4604e5837f78..44cc05cf1b49 100644
--- a/nixos/modules/programs/nautilus-open-any-terminal.nix
+++ b/nixos/modules/programs/nautilus-open-any-terminal.nix
@@ -20,6 +20,12 @@ in
         emulators are listed in <https://github.com/Stunkymonkey/nautilus-open-any-terminal#supported-terminal-emulators>.
       '';
     };
+
+    useGenericTerminalName = lib.mkEnableOption null // {
+      description = ''
+        Whether or not to replace the terminal name with a generic "Terminal" in the context menu.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -36,11 +42,16 @@ in
       "/share/nautilus-python/extensions"
     ];
 
-    programs.dconf = lib.optionalAttrs (cfg.terminal != null) {
+    programs.dconf = lib.optionalAttrs (cfg.terminal != null || cfg.useGenericTerminalName) {
       enable = true;
       profiles.user.databases = [
         {
-          settings."com/github/stunkymonkey/nautilus-open-any-terminal".terminal = cfg.terminal;
+          settings."com/github/stunkymonkey/nautilus-open-any-terminal" = (lib.optionalAttrs (cfg.terminal != null) {
+              terminal = cfg.terminal;
+            })
+            // {
+              use-generic-terminal-name = cfg.useGenericTerminalName;
+            };
           lockAll = true;
         }
       ];
