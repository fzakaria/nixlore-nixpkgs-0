From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki-utils.buildAnkiAddon: add configFile option to withConfig
Date: Mon, 29 Sep 2025 15:43:09 +0000
Message-ID: <447208.patch.17a260ec68b6@nixpkgs.nixlore.dev>
In-Reply-To: <447208@nixpkgs.nixlore.dev>
References: <447208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447208/commits/17a260ec68b61a443214a5115aa8ddef96b288e5
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/addons/anki-utils.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/anki/addons/anki-utils.nix b/pkgs/by-name/an/anki/addons/anki-utils.nix
index 49bb331a0774..39206ad4ca74 100644
--- a/pkgs/by-name/an/anki/addons/anki-utils.nix
+++ b/pkgs/by-name/an/anki/addons/anki-utils.nix
@@ -5,6 +5,7 @@
   lndir,
   formats,
   runCommand,
+  jq,
 }:
 {
   buildAnkiAddon = lib.extendMkDerivation {
@@ -59,13 +60,24 @@
               # config.json file.
               # See https://addon-docs.ankiweb.net/addon-config.html#config-json
               config ? { },
+              # An alternative to `config` that accepts a path to a JSON add-on
+              # config file. The JSON should be structured like the `config`
+              # attribute above.
+              configFile ? null,
               # Path to a folder to be merged with the add-on "user_files" folder.
               # See https://addon-docs.ankiweb.net/addon-config.html#user-files.
               userFiles ? null,
             }:
             let
               metaConfigFormat = formats.json { };
-              addonMetaConfig = metaConfigFormat.generate "meta.json" { inherit config; };
+              addonMetaConfig =
+                if configFile == null then
+                  metaConfigFormat.generate "meta.json" { inherit config; }
+                else
+                  runCommand "meta.json" {
+                    nativeBuildInputs = [ jq ];
+                    inherit configFile;
+                  } ''jq '{ config: . }' "$configFile" >$out'';
             in
             symlinkJoin {
               pname = "${finalAttrs.pname}-with-config";
