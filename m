From: "plegrand-dinum" <pauline.legrand@numerique.gouv.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/programs/chromium: support recommended preferences
Date: Mon, 10 Aug 2026 08:48:31 +0000
Message-ID: <551055.patch.6ebd6d5e14c7@nixpkgs.nixlore.dev>
In-Reply-To: <551055@nixpkgs.nixlore.dev>
References: <551055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551055/commits/6ebd6d5e14c7731493acdca7d2683967a7c20c05
X-GitHub-Login: plegrand-dinum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This changes how policy parameters are defined to allow user overrides.

Before, policy options were locked in `extraOpts` and users could not
change them. This commit splits them:
 - `extraOpts` remains for fixed, locked values.
 - `extraOptsRecommended` is added to provide sensible default values
    that users can easily change later in the browser if they want to.
---
 nixos/modules/programs/chromium.nix | 36 ++++++++++++++++++++++++++++-
 1 file changed, 35 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 9659a186f304..2d2aefd421ce 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -85,7 +85,32 @@ in
       extraOpts = lib.mkOption {
         type = lib.types.attrs;
         description = ''
-          Extra chromium policy options. A list of available policies
+          Extra chromium policy options. These settings are locked and the user cannot change them in the browser later.
+          A list of available policies
+          can be found in the Chrome Enterprise documentation:
+          <https://cloud.google.com/docs/chrome-enterprise/policies/>
+          Make sure the selected policy is supported on Linux and your browser version.
+        '';
+        default = { };
+        example = lib.literalExpression ''
+          {
+            "BrowserSignin" = 0;
+            "SyncDisabled" = true;
+            "PasswordManagerEnabled" = false;
+            "SpellcheckEnabled" = true;
+            "SpellcheckLanguage" = [
+              "de"
+              "en-US"
+            ];
+          }
+        '';
+      };
+
+      extraOptsRecommended = lib.mkOption {
+        type = lib.types.attrs;
+        description = ''
+          Extra chromium policy options in recommended. These are default settings. The user can change them in the browser later if they want to.
+          A list of available policies
           can be found in the Chrome Enterprise documentation:
           <https://cloud.google.com/docs/chrome-enterprise/policies/>
           Make sure the selected policy is supported on Linux and your browser version.
@@ -141,6 +166,9 @@ in
       "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
         text = builtins.toJSON cfg.extraOpts;
       };
+      "chromium/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        text = builtins.toJSON cfg.extraOptsRecommended;
+      };
       "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
         text = builtins.toJSON cfg.initialPrefs;
       };
@@ -156,6 +184,9 @@ in
       "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
         text = builtins.toJSON cfg.extraOpts;
       };
+      "opt/chrome/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        text = builtins.toJSON cfg.extraOptsRecommended;
+      };
       # for brave
       "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
         text = builtins.toJSON defaultProfile;
@@ -163,6 +194,9 @@ in
       "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
         text = builtins.toJSON cfg.extraOpts;
       };
+      "brave/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        text = builtins.toJSON cfg.extraOptsRecommended;
+      };
     };
   };
 }
