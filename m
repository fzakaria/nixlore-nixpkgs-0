From: "Talles Coelho" <talles.hoc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/_1password-gui: support custom allowed browsers
Date: Sat, 05 Dec 2026 04:19:12 +0000
Message-ID: <597793.patch.511c8cfff8e8@nixpkgs.nixlore.dev>
In-Reply-To: <597793@nixpkgs.nixlore.dev>
References: <597793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597793/commits/511c8cfff8e8ad7dd0b7a3928e0617b110f3c1e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf4c1aef07f45f45b50e669ac2a928dfb6242b8b)
---
 nixos/modules/programs/_1password-gui.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/nixos/modules/programs/_1password-gui.nix b/nixos/modules/programs/_1password-gui.nix
index cc27e46fcc7d..a27c67b488b3 100644
--- a/nixos/modules/programs/_1password-gui.nix
+++ b/nixos/modules/programs/_1password-gui.nix
@@ -19,6 +19,16 @@ in
     programs._1password-gui = {
       enable = lib.mkEnableOption "the 1Password GUI application";
 
+      customAllowedBrowsers = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
+        default = [ ];
+        example = lib.literalExpression ''["opera" "vivaldi-bin"]'';
+        description = ''
+          By default, the 1Password browser extension will connect to the 1Password app in many common web browsers, including Chrome, Firefox, Edge, Brave, and Arc. If you want to connect the 1Password app to an unsupported browser, you can specify additional browsers using this option.
+          Refer to <https://support.1password.com/additional-browsers/?linux> for more information.
+        '';
+      };
+
       polkitPolicyOwners = lib.mkOption {
         type = lib.types.listOf lib.types.str;
         default = [ ];
@@ -46,6 +56,11 @@ in
     environment.systemPackages = [ cfg.package ];
     users.groups.onepassword.gid = config.ids.gids.onepassword;
 
+    environment.etc."1password/custom_allowed_browsers" = lib.mkIf (cfg.customAllowedBrowsers != [ ]) {
+      text = lib.concatStringsSep "\n" cfg.customAllowedBrowsers;
+      mode = "0644";
+    };
+
     security.wrappers = {
       "1Password-BrowserSupport" = {
         source = "${cfg.package}/share/1password/1Password-BrowserSupport";
