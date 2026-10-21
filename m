From: "Jairo Llopis" <jairo@moduon.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.yaml: prevent line folding from corrupting long values
Date: Wed, 21 Oct 2026 09:10:06 +0000
Message-ID: <576748.patch.b485ac6947d2@nixpkgs.nixlore.dev>
In-Reply-To: <576748@nixpkgs.nixlore.dev>
References: <576748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576748/commits/b485ac6947d2e10928eb8c09236cbd05aacb65e7
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As explained in https://sourceforge.net/p/ruamel-yaml/tickets/574/, if a `\n` happens to be at character 80, `ruamel.yaml` can decide to split the backslash and the n in different lines, corrupting the contents.

Unluckily, that's the backend used by `remarshal`, which is the backend of `formats.yaml`. Passing a long value with escape sequences could become corrupted.

Passing `--width inf` disables the folding, so the scalars are emitted
verbatim.

The same applies to the two callers that run `remarshal` directly instead
of going through the formats.

Assisted-by: Goose + MiniMax M3.1 Flash
---
 nixos/modules/services/networking/knot-resolver.nix |  2 +-
 pkgs/by-name/da/dashy-ui/package.nix                |  2 +-
 pkgs/pkgs-lib/formats/yaml-1-1/default.nix          |  2 +-
 pkgs/pkgs-lib/formats/yaml-1-2/default.nix          |  2 +-
 pkgs/pkgs-lib/tests/formats.nix                     | 11 +++++++++++
 5 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/knot-resolver.nix b/nixos/modules/services/networking/knot-resolver.nix
index a794a0c9b716..6e478fd2f717 100644
--- a/nixos/modules/services/networking/knot-resolver.nix
+++ b/nixos/modules/services/networking/knot-resolver.nix
@@ -21,7 +21,7 @@ let
         __structuredAttrs = true;
       }
       ''
-        printf "%s" "$value" | remarshal --from json --to yaml-1.1 > "$out"
+        printf "%s" "$value" | remarshal --from json --to yaml-1.1 --width inf > "$out"
         ${
           # We skip validation if the build platform cannot execute # the binary targeting the host platform.
           lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
diff --git a/pkgs/by-name/da/dashy-ui/package.nix b/pkgs/by-name/da/dashy-ui/package.nix
index 2eff210b1256..89baa1f4d895 100644
--- a/pkgs/by-name/da/dashy-ui/package.nix
+++ b/pkgs/by-name/da/dashy-ui/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Config validation needs to happen after yarnConfigHook, since it's what sets the yarn offline cache
   preBuild = lib.optionalString (settings != { }) ''
     echo "Writing settings override..."
-    json2yaml '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml
+    json2yaml --width inf '${builtins.toFile "conf.json" (builtins.toJSON settings)}' user-data/conf.yml
     yarn validate-config --offline
   '';
   installPhase = ''
diff --git a/pkgs/pkgs-lib/formats/yaml-1-1/default.nix b/pkgs/pkgs-lib/formats/yaml-1-1/default.nix
index 03c91dadff85..12d1e3be86b9 100644
--- a/pkgs/pkgs-lib/formats/yaml-1-1/default.nix
+++ b/pkgs/pkgs-lib/formats/yaml-1-1/default.nix
@@ -21,7 +21,7 @@
               __structuredAttrs = true;
             }
             ''
-              remarshal --from json --to yaml-1.1${lib.optionalString tags " --yaml-tags"} ${
+              remarshal --from json --to yaml-1.1 --width inf${lib.optionalString tags " --yaml-tags"} ${
                 # attributes with null values are omitted from the JSON with structured attrs
                 # yaml_1_1Null test keeps this in check
                 if value == null then ''<(echo "null")'' else ''--unwrap value "$NIX_ATTRS_JSON_FILE"''
diff --git a/pkgs/pkgs-lib/formats/yaml-1-2/default.nix b/pkgs/pkgs-lib/formats/yaml-1-2/default.nix
index 46dd117638d2..2c93bebf2cf9 100644
--- a/pkgs/pkgs-lib/formats/yaml-1-2/default.nix
+++ b/pkgs/pkgs-lib/formats/yaml-1-2/default.nix
@@ -21,7 +21,7 @@
               __structuredAttrs = true;
             }
             ''
-              json2yaml${lib.optionalString tags " --yaml-tags"} ${
+              json2yaml --width inf${lib.optionalString tags " --yaml-tags"} ${
                 # attributes with null values are omitted from the JSON with structured attrs
                 # yaml_1_2Null test keeps this in check
                 if value == null then ''<(echo "null")'' else ''--unwrap value "$NIX_ATTRS_JSON_FILE"''
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ed94634d7fa4..bf3ee81b091c 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -240,6 +240,17 @@ runBuildTests {
     '';
   };
 
+  # Regression test: https://sourceforge.net/p/ruamel-yaml/tickets/574/
+  yaml_1_2EscapedNewline = shouldPass {
+    format = formats.yaml_1_2 { };
+    input = {
+      valuesContent = "word word word word word word word word\\nname.of \\\"thing\\\" {\\n  more words";
+    };
+    expected = ''
+      valuesContent: word word word word word word word word\nname.of \"thing\" {\n  more words
+    '';
+  };
+
   yaml_1_1Tags = shouldPass {
     format = formats.yaml_1_1 { tags = true; };
     input = {
