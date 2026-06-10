From: "Benedikt Rips" <benedikt.rips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/languagetool: add 'n-grams' option
Date: Wed, 10 Jun 2026 11:54:11 +0000
Message-ID: <530324.patch.267b71ffce55@nixpkgs.nixlore.dev>
In-Reply-To: <530324@nixpkgs.nixlore.dev>
References: <530324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530324/commits/267b71ffce551258f579f79563250900d7a52cab
X-GitHub-Login: bmrips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LanguageTool can make use of large n-gram data sets to detect errors
with words that are often confused. The `n-gram` option sets up this
feature by downloading the enabled n-gram data sets and setting the
LanguageTool instance's language model.

See https://dev.languagetool.org/finding-errors-using-n-gram-data for
more information.
---
 nixos/modules/services/misc/languagetool.nix | 64 +++++++++++++++++++-
 nixos/tests/languagetool.nix                 | 19 +++++-
 2 files changed, 80 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/languagetool.nix b/nixos/modules/services/misc/languagetool.nix
index e0195dcaca6b..334af992d04c 100644
--- a/nixos/modules/services/misc/languagetool.nix
+++ b/nixos/modules/services/misc/languagetool.nix
@@ -36,6 +36,57 @@ in
       '';
     };
 
+    n-grams =
+      let
+        mkNGramsLangModule =
+          {
+            language,
+            url,
+            hash,
+          }:
+          {
+            enable = lib.mkEnableOption "${language} n-gram data";
+            package = lib.mkOption {
+              description = "The ${language} n-gram data package.";
+              type = lib.types.package;
+              default = pkgs.fetchzip { inherit url hash; };
+              defaultText = lib.literalExpression ''
+                pkgs.fetchzip {
+                  url = "${url}";
+                  hash = "${hash}";
+                }
+              '';
+            };
+          };
+      in
+      {
+        de = mkNGramsLangModule {
+          language = "German";
+          url = "https://languagetool.org/download/ngram-data/ngrams-de-20150819.zip";
+          hash = "sha256-b+dPqDhXZQpVOGwDJOO4bFTQ15hhOSG6WPCx8RApfNg=";
+        };
+        en = mkNGramsLangModule {
+          language = "English";
+          url = "https://languagetool.org/download/ngram-data/ngrams-en-20150817.zip";
+          hash = "sha256-v3Ym6CBJftQCY5FuY6s5ziFvHKAyYD3fTHr99i6N8sE=";
+        };
+        es = mkNGramsLangModule {
+          language = "Spanish";
+          url = "https://languagetool.org/download/ngram-data/ngrams-es-20150915.zip";
+          hash = "sha256-mA2dFEscDNr4tJQzQnpssNAmiSpd9vaDX8e+21OJUgQ=";
+        };
+        fr = mkNGramsLangModule {
+          language = "French";
+          url = "https://languagetool.org/download/ngram-data/ngrams-fr-20150913.zip";
+          hash = "sha256-z+JJe8MeI9YXE2wUA2acK9SuQrMZ330QZCF9e234FCk=";
+        };
+        nl = mkNGramsLangModule {
+          language = "Dutch";
+          url = "https://languagetool.org/download/ngram-data/ngrams-nl-20181229.zip";
+          hash = "sha256-bHOEdb2R7UYvXjqL7MT4yy3++hNMVwnG7TJvvd3Feg8=";
+        };
+      };
+
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
@@ -76,8 +127,17 @@ in
     ] "The jre is now always taken from the package's jre attribute.")
   ];
 
-  config = lib.mkIf cfg.enable {
-    systemd.services.languagetool = {
+  config = {
+    services.languagetool.settings.languageModel =
+      let
+        enabledNGrams = lib.filterAttrs (_: v: v.enable) cfg.n-grams;
+        buildCommand = lib.concatLines (
+          [ "mkdir $out" ] ++ lib.mapAttrsToList (n: v: "ln -s ${v.package} $out/${n}") enabledNGrams
+        );
+      in
+      lib.mkIf (enabledNGrams != { }) (pkgs.runCommand "languagetool_n-grams" { } buildCommand);
+
+    systemd.services.languagetool = lib.mkIf cfg.enable {
       description = "LanguageTool HTTP server";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
diff --git a/nixos/tests/languagetool.nix b/nixos/tests/languagetool.nix
index 401922403446..b39748896f1b 100644
--- a/nixos/tests/languagetool.nix
+++ b/nixos/tests/languagetool.nix
@@ -1,6 +1,7 @@
 { lib, ... }:
 let
   port = 8082;
+  apiCheck = "http://localhost:${toString port}/v2/check";
 in
 {
   name = "languagetool";
@@ -9,12 +10,28 @@ in
   containers.machine.services.languagetool = {
     enable = true;
     inherit port;
+    n-grams = {
+      de.enable = true;
+      en.enable = true;
+      es.enable = true;
+      fr.enable = true;
+      nl.enable = true;
+    };
   };
 
   testScript = ''
     machine.start()
     machine.wait_for_unit("languagetool.service")
     machine.wait_for_open_port(${toString port})
-    machine.wait_until_succeeds('curl -d "language=en-US" -d "text=a simple test" http://localhost:${toString port}/v2/check')
+    machine.wait_until_succeeds('curl -d "language=en-US" -d "text=a simple test" ${apiCheck}')
+
+    with subtest("n-grams are enabled"):
+      import json
+      response = machine.succeed('curl -d "language=en-US" -d "text=Don’t forget to put on the breaks." ${apiCheck}')
+      data = json.loads(response)
+      t.assertEqual(data["matches"][0]["rule"]["id"], "CONFUSION_RULE_BREAKS_BRAKES")
+      response = machine.succeed('curl -d "language=de-DE" -d "text=In den christlichen Traditionen gibt es unterschiedliche Anleitungen zur Mediation und Kontemplation." ${apiCheck}')
+      data = json.loads(response)
+      t.assertEqual(data["matches"][0]["rule"]["id"], "CONFUSION_RULE_MEDIATION_MEDITATION")
   '';
 }
