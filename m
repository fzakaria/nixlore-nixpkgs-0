From: "Nicolai Weitkemper" <kontakt@nicolaiweitkemper.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/thunderbird: add languagePacks config
Date: Mon, 22 Dec 2025 00:37:52 +0000
Message-ID: <473129.patch.08691f35f215@nixpkgs.nixlore.dev>
In-Reply-To: <473129@nixpkgs.nixlore.dev>
References: <473129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473129/commits/08691f35f215750413d4ed3e5fdfe2cb22e69d7f
X-GitHub-Login: NicoWeio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In analogy to https://github.com/NixOS/nixpkgs/pull/206698/
---
 nixos/modules/programs/thunderbird.nix | 87 ++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)

diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
index b15c1df60943..bc9b1cf8894b 100644
--- a/nixos/modules/programs/thunderbird.nix
+++ b/nixos/modules/programs/thunderbird.nix
@@ -65,6 +65,84 @@ in
         - `"clear"`: Value has no effect. Resets to factory defaults on each startup.
       '';
     };
+
+    languagePacks = lib.mkOption {
+      # Available languages can be found in https://releases.mozilla.org/pub/thunderbird/releases/${cfg.package.version}/linux-x86_64/xpi/
+      type = lib.types.listOf (
+        lib.types.enum [
+          "af"
+          "ar"
+          "ast"
+          "be"
+          "bg"
+          "br"
+          "ca"
+          "cak"
+          "cs"
+          "cy"
+          "da"
+          "de"
+          "dsb"
+          "el"
+          "en-CA"
+          "en-GB"
+          "en-US"
+          "es-AR"
+          "es-ES"
+          "es-MX"
+          "et"
+          "eu"
+          "fi"
+          "fr"
+          "fy-NL"
+          "ga-IE"
+          "gd"
+          "gl"
+          "he"
+          "hr"
+          "hsb"
+          "hu"
+          "hy-AM"
+          "id"
+          "is"
+          "it"
+          "ja"
+          "ka"
+          "kab"
+          "kk"
+          "ko"
+          "lt"
+          "lv"
+          "ms"
+          "nb-NO"
+          "nl"
+          "nn-NO"
+          "pa-IN"
+          "pl"
+          "pt-BR"
+          "pt-PT"
+          "rm"
+          "ro"
+          "ru"
+          "sk"
+          "sl"
+          "sq"
+          "sr"
+          "sv-SE"
+          "th"
+          "tr"
+          "uk"
+          "uz"
+          "vi"
+          "zh-CN"
+          "zh-TW"
+        ]
+      );
+      default = [ ];
+      description = ''
+        The language packs to install.
+      '';
+    };
   };
 
   config = lib.mkIf cfg.enable {
@@ -82,6 +160,15 @@ in
         Value = value;
         Status = cfg.preferencesStatus;
       }) cfg.preferences;
+      ExtensionSettings = builtins.listToAttrs (
+        builtins.map (
+          lang:
+          lib.attrsets.nameValuePair "langpack-${lang}@thunderbird.mozilla.org" {
+            installation_mode = "normal_installed";
+            install_url = "https://releases.mozilla.org/pub/thunderbird/releases/${cfg.package.version}/linux-x86_64/xpi/${lang}.xpi";
+          }
+        ) cfg.languagePacks
+      );
     };
   };
 
