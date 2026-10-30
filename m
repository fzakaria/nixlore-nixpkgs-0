From: "Diamo" <github.gangly602@slmails.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] i swear im a good programmer
Date: Fri, 30 Oct 2026 23:37:29 +0000
Message-ID: <581190.patch.298d319519c5@nixpkgs.nixlore.dev>
In-Reply-To: <581190@nixpkgs.nixlore.dev>
References: <581190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581190/commits/298d319519c58d4190c7af9aa10d382517e5277c
X-GitHub-Login: diamo-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/nautilus-open-any-terminal.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/nautilus-open-any-terminal.nix b/nixos/modules/programs/nautilus-open-any-terminal.nix
index 2ef0e346b9ff..44cc05cf1b49 100644
--- a/nixos/modules/programs/nautilus-open-any-terminal.nix
+++ b/nixos/modules/programs/nautilus-open-any-terminal.nix
@@ -42,12 +42,12 @@ in
       "/share/nautilus-python/extensions"
     ];
 
-    programs.dconf = lib.optionalAttrs (cfg.terminal != null or cfg.useGenericTerminalName) {
+    programs.dconf = lib.optionalAttrs (cfg.terminal != null || cfg.useGenericTerminalName) {
       enable = true;
       profiles.user.databases = [
         {
           settings."com/github/stunkymonkey/nautilus-open-any-terminal" = (lib.optionalAttrs (cfg.terminal != null) {
-              terminal = cfg.terminal
+              terminal = cfg.terminal;
             })
             // {
               use-generic-terminal-name = cfg.useGenericTerminalName;
