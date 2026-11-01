From: "Ulises Britos" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/chromium: copy policy files during activation
Date: Sun, 01 Nov 2026 16:12:45 +0000
Message-ID: <581819.patch.4a6fc5ca8b67@nixpkgs.nixlore.dev>
In-Reply-To: <581819@nixpkgs.nixlore.dev>
References: <581819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581819/commits/4a6fc5ca8b67d734d6cbd11a279598ac3b94b2f7
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/chromium.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 2d2aefd421ce..276ac49c5d16 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -161,12 +161,15 @@ in
             source = "${cfg.plasmaBrowserIntegrationPackage}/etc/chromium/native-messaging-hosts/org.kde.plasma.browser_integration.json";
           };
       "chromium/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        mode = "0644";
         text = builtins.toJSON defaultProfile;
       };
       "chromium/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOpts;
       };
       "chromium/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOptsRecommended;
       };
       "chromium/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
@@ -179,22 +182,28 @@ in
             source = "${cfg.plasmaBrowserIntegrationPackage}/etc/opt/chrome/native-messaging-hosts/org.kde.plasma.browser_integration.json";
           };
       "opt/chrome/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        mode = "0644";
         text = builtins.toJSON defaultProfile;
       };
       "opt/chrome/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOpts;
       };
       "opt/chrome/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOptsRecommended;
       };
       # for brave
       "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
+        mode = "0644";
         text = builtins.toJSON defaultProfile;
       };
       "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOpts;
       };
       "brave/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
+        mode = "0644";
         text = builtins.toJSON cfg.extraOptsRecommended;
       };
     };
