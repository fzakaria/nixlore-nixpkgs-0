From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stash-clipboard: allow setting service arguments
Date: Fri, 17 Jul 2026 17:16:41 +0000
Message-ID: <542997.patch.1c9ab4f50792@nixpkgs.nixlore.dev>
In-Reply-To: <542997@nixpkgs.nixlore.dev>
References: <542997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542997/commits/1c9ab4f50792a6fb1dfeb33809d8333264e9fa6b
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/stash-clipboard.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/stash-clipboard.nix b/nixos/modules/services/misc/stash-clipboard.nix
index 634f6433f118..ca9e5a093d66 100644
--- a/nixos/modules/services/misc/stash-clipboard.nix
+++ b/nixos/modules/services/misc/stash-clipboard.nix
@@ -26,7 +26,18 @@ in
       type = types.listOf types.str;
       default = [ ];
       example = [ "--max-items 10" ];
-      description = "A list of arguments to pass to stash watch.";
+      description = ''
+        A list of arguments which are passed to `stash`. For a list of available arguments, run `stash --help`.
+      '';
+    };
+
+    serviceArguments = mkOption {
+      type = types.listOf types.str;
+      default = [ ];
+      example = [ "--persist" ];
+      description = ''
+        A list of arguments which are passed to `stash watch`. For a list of available arguments, run `stash watch --help`.
+      '';
     };
 
     filterFile = mkOption {
@@ -61,7 +72,7 @@ in
         wantedBy = [ "graphical-session.target" ];
         after = [ "graphical-session.target" ];
         serviceConfig = {
-          ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.arguments} watch";
+          ExecStart = "${getExe cfg.package} ${concatStringsSep " " cfg.arguments} watch ${concatStringsSep " " cfg.serviceArguments}";
           LoadCredential = mkIf (cfg.filterFile != "") "clipboard_filter:${cfg.filterFile}";
         };
         environment = mkIf (cfg.excludedApps != [ ]) {
