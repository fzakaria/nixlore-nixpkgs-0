From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mkProtonBinDerivation: add userSettings
Date: Sat, 14 Nov 2026 14:16:09 +0000
Message-ID: <588189.patch.743b05ef5a59@nixpkgs.nixlore.dev>
In-Reply-To: <588189@nixpkgs.nixlore.dev>
References: <588189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588189/commits/743b05ef5a59a8bbaf9649a7f0a93a1408308713
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../special/mkprotonbinderivation.section.md  | 29 +++++++++++++++++++
 doc/redirects.json                            |  3 ++
 .../proton/mk-proton-bin-derivation.nix       | 14 ++++++++-
 3 files changed, 45 insertions(+), 1 deletion(-)

diff --git a/doc/build-helpers/special/mkprotonbinderivation.section.md b/doc/build-helpers/special/mkprotonbinderivation.section.md
index e9d750c31a78..e9252bd5235a 100644
--- a/doc/build-helpers/special/mkprotonbinderivation.section.md
+++ b/doc/build-helpers/special/mkprotonbinderivation.section.md
@@ -31,6 +31,15 @@ Without the patch, Wine skips `wine.inf` on upgrades, because every file in the
 
   _Default value:_ `pname`.
 
+`userSettings` (Attribute set of strings; _optional_)
+
+: Environment variables written to the tool's `user_settings.py`, which Proton applies to every game run with it.
+  Variables already set in the environment, for example in a game's launch options, take precedence.
+  Only has an effect on tools that ship a `proton` script.
+  Can be changed with `overrideAttrs`.
+
+  _Default value:_ `{ }`, which writes no `user_settings.py`.
+
 ## Update script {#sec-pkgs-mkProtonBinDerivation-update-script}
 
 `pkgs.proton-bin-update-script` creates a `passthru.updateScript` for packages built with `mkProtonBinDerivation`.
@@ -108,3 +117,23 @@ mkProtonBinDerivation (finalAttrs: {
 ```
 
 :::
+
+:::{.example #ex-pkgs-mkProtonBinDerivation-userSettings}
+
+# Setting environment variables for every game
+
+```nix
+{ pkgs, ... }:
+{
+  programs.steam.extraCompatPackages = [
+    (pkgs.proton-ge-bin.overrideAttrs {
+      userSettings = {
+        PROTON_LOG = "1";
+        DXVK_HUD = "devinfo,fps";
+      };
+    })
+  ];
+}
+```
+
+:::
diff --git a/doc/redirects.json b/doc/redirects.json
index 1c1d58869de8..32c14fced5e0 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -2531,6 +2531,9 @@
   "ex-pkgs-mkProtonBinDerivation-steamDisplayName": [
     "index.html#ex-pkgs-mkProtonBinDerivation-steamDisplayName"
   ],
+  "ex-pkgs-mkProtonBinDerivation-userSettings": [
+    "index.html#ex-pkgs-mkProtonBinDerivation-userSettings"
+  ],
   "sec-redisTestHook": [
     "index.html#sec-redisTestHook"
   ],
diff --git a/pkgs/build-support/proton/mk-proton-bin-derivation.nix b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
index a316534b02e1..2b1c36ca23ce 100644
--- a/pkgs/build-support/proton/mk-proton-bin-derivation.nix
+++ b/pkgs/build-support/proton/mk-proton-bin-derivation.nix
@@ -14,6 +14,7 @@ lib.extendMkDerivation {
       variants,
       meta ? { },
       steamDisplayName ? finalAttrs.pname,
+      userSettings ? { },
       ...
     }@args:
     let
@@ -41,7 +42,7 @@ lib.extendMkDerivation {
       __structuredAttrs = true;
       strictDeps = true;
 
-      inherit steamDisplayName;
+      inherit steamDisplayName userSettings;
 
       inherit (variants.${stdenvNoCC.hostPlatform.system}) src toolName;
 
@@ -69,6 +70,17 @@ lib.extendMkDerivation {
           rm $steamcompattool/proton
           cp $src/proton $steamcompattool
         fi
+      ''
+      + lib.optionalString (finalAttrs.userSettings != { }) ''
+        echo "user_settings = "${
+          lib.escapeShellArg (
+            lib.throwIfNot (lib.all lib.isString (lib.attrValues finalAttrs.userSettings))
+              "${finalAttrs.pname}: the values of `userSettings` must be strings"
+              (builtins.toJSON finalAttrs.userSettings)
+          )
+        } > $steamcompattool/user_settings.py
+      ''
+      + ''
 
         runHook postInstall
       '';
