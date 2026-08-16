From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] lib.options: emit standard JSON Schema examples keyword in optionToDoc
Date: Sun, 16 Aug 2026 16:11:02 +0000
Message-ID: <553364.patch.795a14e98f87@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364/commits/795a14e98f8754b8d0126a7dacc47b909b3c9319
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix    | 1 +
 lib/tests/misc.nix | 8 ++++++++
 2 files changed, 9 insertions(+)

diff --git a/lib/options.nix b/lib/options.nix
index 0898b4fc6a87..c463f2d5361d 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -1045,6 +1045,7 @@ rec {
               removeAttrs doc (nonStandardKeys ++ optional (doc.description == null) "description")
               // tRes.schema
               // optionalAttrs (opt ? default && isJsonValue opt.default) { default = opt.default; }
+              // optionalAttrs (opt ? example && isJsonValue opt.example) { examples = [ opt.example ]; }
               // optionalAttrs (doc ? default) { ${ext "defaultText"} = doc.default; }
               // optionalAttrs (doc ? example) { ${ext "example"} = doc.example; }
               // optionalAttrs (doc ? relatedPackages) { ${ext "relatedPackages"} = doc.relatedPackages; }
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b187217efb2c..d80f6ddcd766 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3372,6 +3372,7 @@ runTests {
           options.boot.enable = lib.mkOption {
             type = lib.types.bool;
             default = false;
+            example = true;
             description = "Enable boot";
           };
           options.services.nginx.virtualHosts = lib.mkOption {
@@ -3448,6 +3449,8 @@ runTests {
         bootEnableHasNoName = !(optionDoc.properties.boot.properties.enable ? name);
         bootEnableReadOnly = optionDoc.properties.boot.properties.enable.readOnly;
         bootEnableDeclarations = optionDoc.properties.boot.properties.enable."x-declarations";
+        bootEnableExamples = optionDoc.properties.boot.properties.enable.examples;
+        bootEnableExample = optionDoc.properties.boot.properties.enable."x-example";
 
         # Submodule nesting via additionalProperties (for attrsOf submodule)
         vhostDescription =
@@ -3497,6 +3500,11 @@ runTests {
       bootEnableHasNoName = true;
       bootEnableReadOnly = false;
       bootEnableDeclarations = [ ];
+      bootEnableExamples = [ true ];
+      bootEnableExample = {
+        _type = "literalExpression";
+        text = "true";
+      };
 
       vhostDescription = "Virtual hosts";
       vhostType = "object";
