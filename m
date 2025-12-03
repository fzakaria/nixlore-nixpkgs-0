From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firefox: make languagepack exclusive to firefox
Date: Wed, 03 Dec 2025 08:06:47 +0000
Message-ID: <467398.patch.f0463bb00886@nixpkgs.nixlore.dev>
In-Reply-To: <467398@nixpkgs.nixlore.dev>
References: <467398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467398/commits/f0463bb008864354c45f2016d25ce9e028e791bc
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/firefox/default.nix | 124 ------------------
 nixos/modules/programs/firefox/firefox.nix | 142 ++++++++++++++++++++-
 2 files changed, 140 insertions(+), 126 deletions(-)

diff --git a/nixos/modules/programs/firefox/default.nix b/nixos/modules/programs/firefox/default.nix
index aec6a3209e10..6607cfb09810 100644
--- a/nixos/modules/programs/firefox/default.nix
+++ b/nixos/modules/programs/firefox/default.nix
@@ -112,121 +112,6 @@ let
           '';
         };
 
-        languagePacks = lib.mkOption {
-          # Available languages can be found in https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/
-          type = lib.types.listOf (
-            lib.types.enum [
-              "ach"
-              "af"
-              "an"
-              "ar"
-              "ast"
-              "az"
-              "be"
-              "bg"
-              "bn"
-              "br"
-              "bs"
-              "ca-valencia"
-              "ca"
-              "cak"
-              "cs"
-              "cy"
-              "da"
-              "de"
-              "dsb"
-              "el"
-              "en-CA"
-              "en-GB"
-              "en-US"
-              "eo"
-              "es-AR"
-              "es-CL"
-              "es-ES"
-              "es-MX"
-              "et"
-              "eu"
-              "fa"
-              "ff"
-              "fi"
-              "fr"
-              "fur"
-              "fy-NL"
-              "ga-IE"
-              "gd"
-              "gl"
-              "gn"
-              "gu-IN"
-              "he"
-              "hi-IN"
-              "hr"
-              "hsb"
-              "hu"
-              "hy-AM"
-              "ia"
-              "id"
-              "is"
-              "it"
-              "ja"
-              "ka"
-              "kab"
-              "kk"
-              "km"
-              "kn"
-              "ko"
-              "lij"
-              "lt"
-              "lv"
-              "mk"
-              "mr"
-              "ms"
-              "my"
-              "nb-NO"
-              "ne-NP"
-              "nl"
-              "nn-NO"
-              "oc"
-              "pa-IN"
-              "pl"
-              "pt-BR"
-              "pt-PT"
-              "rm"
-              "ro"
-              "ru"
-              "sat"
-              "sc"
-              "sco"
-              "si"
-              "sk"
-              "skr"
-              "sl"
-              "son"
-              "sq"
-              "sr"
-              "sv-SE"
-              "szl"
-              "ta"
-              "te"
-              "tg"
-              "th"
-              "tl"
-              "tr"
-              "trs"
-              "uk"
-              "ur"
-              "uz"
-              "vi"
-              "xh"
-              "zh-CN"
-              "zh-TW"
-            ]
-          );
-          default = [ ];
-          description = ''
-            The language packs to install.
-          '';
-        };
-
         autoConfig = lib.mkOption {
           type = lib.types.lines;
           default = "";
@@ -283,15 +168,6 @@ let
                 Status = cfg.preferencesStatus;
               }) cfg.preferences
             );
-            ExtensionSettings = builtins.listToAttrs (
-              map (
-                lang:
-                lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
-                  installation_mode = "normal_installed";
-                  install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
-                }
-              ) cfg.languagePacks
-            );
           };
           finalPackage = cfg.package.override (old: {
             extraPrefsFiles =
diff --git a/nixos/modules/programs/firefox/firefox.nix b/nixos/modules/programs/firefox/firefox.nix
index 50d98e710ff8..5b237c4f9a39 100644
--- a/nixos/modules/programs/firefox/firefox.nix
+++ b/nixos/modules/programs/firefox/firefox.nix
@@ -1,10 +1,12 @@
 mkFirefoxBaseModule:
 {
+  config,
   lib,
   pkgs,
   ...
 }:
 let
+  cfg = config.programs.firefox;
   baseModule = mkFirefoxBaseModule {
     variant = "firefox";
     prettyName = "Firefox";
@@ -17,7 +19,10 @@ let
   };
 in
 {
-  imports =
+  imports = [
+    baseModule
+  ]
+  ++
     lib.mapAttrsToList
       (
         name: pkg:
@@ -41,8 +46,141 @@ in
         ugetIntegrator = "uget-integrator";
       };
 
-  inherit (baseModule) config options;
+  options = {
+    programs.firefox = {
 
+      languagePacks = lib.mkOption {
+        # Available languages can be found in https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/
+        type = lib.types.listOf (
+          lib.types.enum [
+            "ach"
+            "af"
+            "an"
+            "ar"
+            "ast"
+            "az"
+            "be"
+            "bg"
+            "bn"
+            "br"
+            "bs"
+            "ca-valencia"
+            "ca"
+            "cak"
+            "cs"
+            "cy"
+            "da"
+            "de"
+            "dsb"
+            "el"
+            "en-CA"
+            "en-GB"
+            "en-US"
+            "eo"
+            "es-AR"
+            "es-CL"
+            "es-ES"
+            "es-MX"
+            "et"
+            "eu"
+            "fa"
+            "ff"
+            "fi"
+            "fr"
+            "fur"
+            "fy-NL"
+            "ga-IE"
+            "gd"
+            "gl"
+            "gn"
+            "gu-IN"
+            "he"
+            "hi-IN"
+            "hr"
+            "hsb"
+            "hu"
+            "hy-AM"
+            "ia"
+            "id"
+            "is"
+            "it"
+            "ja"
+            "ka"
+            "kab"
+            "kk"
+            "km"
+            "kn"
+            "ko"
+            "lij"
+            "lt"
+            "lv"
+            "mk"
+            "mr"
+            "ms"
+            "my"
+            "nb-NO"
+            "ne-NP"
+            "nl"
+            "nn-NO"
+            "oc"
+            "pa-IN"
+            "pl"
+            "pt-BR"
+            "pt-PT"
+            "rm"
+            "ro"
+            "ru"
+            "sat"
+            "sc"
+            "sco"
+            "si"
+            "sk"
+            "skr"
+            "sl"
+            "son"
+            "sq"
+            "sr"
+            "sv-SE"
+            "szl"
+            "ta"
+            "te"
+            "tg"
+            "th"
+            "tl"
+            "tr"
+            "trs"
+            "uk"
+            "ur"
+            "uz"
+            "vi"
+            "xh"
+            "zh-CN"
+            "zh-TW"
+          ]
+        );
+        default = [ ];
+        description = ''
+          The language packs to install.
+        '';
+      };
+    };
+  };
+
+  config = {
+    programs.firefox = {
+      policies = {
+        ExtensionSettings = builtins.listToAttrs (
+          map (
+            lang:
+            lib.attrsets.nameValuePair "langpack-${lang}@firefox.mozilla.org" {
+              installation_mode = "normal_installed";
+              install_url = "https://releases.mozilla.org/pub/firefox/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+            }
+          ) cfg.languagePacks
+        );
+      };
+    };
+  };
   meta.maintainers = with lib.maintainers; [
     linsui
   ];
