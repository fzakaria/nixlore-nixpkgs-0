From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] utils: init genSecretsReplacement
Date: Thu, 26 Mar 2026 21:23:40 +0000
Message-ID: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858/commits/14dc5d0eda7a21795abe8c67c7c576a3af485f30
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |   3 +-
 nixos/lib/utils.nix                           | 381 ++++++++++++------
 nixos/tests/utils/default.nix                 |   1 +
 nixos/tests/utils/genJqSecretsReplacement.nix |  49 ++-
 nixos/tests/utils/genSecretsReplacement.nix   | 200 +++++++++
 .../re/replace-secret/replace-secret.py       |  22 +-
 6 files changed, 523 insertions(+), 133 deletions(-)
 create mode 100644 nixos/tests/utils/genSecretsReplacement.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 57e443dfd8dc..3a69f19fa403 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -181,6 +181,7 @@
   They were missing before because Ceph omitted logs when this directory was missing.
   Ceph logs can grow large, so you may want to configure rotation of these logs.
 
+
 ## Nixpkgs Library {#sec-nixpkgs-release-26.11-lib}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
@@ -198,4 +199,4 @@
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.11-lib-additions-improvements}
 
-- Create the first release note entry in this section!
+- `genSecretsReplacement` have been added which generates a config file with secrets in any format (YAML, json, INI, etc.) using a nix function generator like `toJSON`. `genJqSecretsReplacement` is now implemented using `genSecretsReplacement`.
diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 224d7ad90330..ff7d40101532 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -13,11 +13,11 @@ let
     concatMapStringsSep
     concatStringsSep
     elem
-    escapeShellArg
     filter
     flatten
     foldl'
     getName
+    hasAttr
     hasPrefix
     hasSuffix
     imap0
@@ -245,7 +245,7 @@ let
               };
             }
           ];
-        } "_secret" -> { ".example[1].relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }
+        } "_secret" -> { ".example.1.relevant.secret" = { _secret = "/path/to/secret"; quote = true; }; }
     */
     recursiveGetAttrsetWithJqPrefix =
       item: attr:
@@ -265,7 +265,7 @@ let
               recurse (prefix + (if prefix == "." then "" else ".") + escapedName) item.${name}
             ) (attrNames item)
           else if isList item then
-            imap0 (index: item: recurse (prefix + "[${toString index}]") item) item
+            imap0 (index: item: recurse (prefix + ''."${toString index}"'') item) item
           else
             [ ];
       in
@@ -275,127 +275,238 @@ let
       Takes some options, an attrset and a file path and generates a bash snippet that
       outputs a JSON file at the file path with all instances of
 
+      ```nix
       { _secret = "/path/to/secret" }
+      ```
 
-      in the attrset replaced with the contents of the file
-      "/path/to/secret" in the output JSON.
+      in the attrset replaced with the contents of the file `/path/to/secret`.
 
-      The first argument exposes the following options:
+      This function uses `genSecretsReplacement` under the hood with its first input value
+      set to generate JSON configurations files. See the documentation for that function
+      for examples, implementation details and documentation about all inputs.
+    */
+    genJqSecretsReplacement = genSecretsReplacement {
+      generator = (pkgs.formats.json { }).generate;
+      escape_style = "json";
+    };
 
-      - attr: The name of the secret attribute that will be processed, defaults to "_secret"
-      - loadCredential: A boolean determining whether the script should load secrets directly (false)
-        or load them from $CREDENTIALS_DIRECTORY (true). In the latter case the output attribute set
-        will contain a .credentials attribute with the necessary credential list that can be passed
-        to systemd's `LoadCredential=` option.
+    /*
+      Used to generate a configuration file which contains secrets
+      whithout storing the secrets in the nix store.
 
-      The output of this utility is an attribute set containing the main script and optionally
-      a list of credentials:
+      :::{.info}
+      This function expects the secrets to be readily available on the
+      target host at pre-established locations. An out of band tool is
+      required to transport the secrets.
 
-      {
-        # The main script
-        script = "...";
+      Further documentation can be found
+      [in the nixpkgs manual](https://nixos.org/nixpkgs/manual/index.html#sec-secrets).
+      :::
 
-        # If the loadCredential option was set:
-        credentials = [
-          "secret1:/path/to/secret1"
-          #...
-        ];
-      }
+      Takes a config file generator, some options for fine tuning, the
+      config file expressed in nix - an arbitrary value of nested lists
+      and attrsets - and a file path where the config file will be
+      created on the target host.
+
+      This function will store in the nix store a version of the given
+      config file with secrets replaced by uniquely identifiable
+      placeholders. It then generates a bash snippet that takes the
+      config file in the nix store and creates the config file in the
+      wanted location with all placeholders replaced with the decrypted
+      secrets.
+
+      By default, this function assumes the user running the bash script
+      can access all files containing the required secrets. If that's
+      not the case, the `loadCredential` attribute can be set to `true`
+      to make use of
+      [systemd's `LoadCredential` feature](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html?#LoadCredential=ID:PATH)
+      that bypasses this permission issue.
 
-      When a configuration option accepts an attrset that is finally
-      converted to JSON, this makes it possible to let the user define
-      arbitrary secret values.
+      # Inputs
 
-      Example:
-        If the file "/path/to/secret" contains the string
-        "topsecretpassword1234",
+      `generator`
 
-        genJqSecretsReplacement { } {
-          example = [
-            {
-              irrelevant = "not interesting";
-            }
-            {
-              ignored = "ignored attr";
-              relevant = {
-                secret = {
-                  _secret = "/path/to/secret";
-                };
+      : 1\. Generator attrset with two attrs:
+
+        - `generator`: `String -> a -> String` the function generating
+          the config file. It takes two arguments, the path where the
+          file should be created and an arbitrary value of nested lists
+          and attrsets, with secrets replaced by placeholders. It must
+          produce a file in the expected format (json, yaml, etc.) in
+          the nix store. It returns a string which is the path to the
+          config file.
+
+        - `escape_style`: a string which currently can only be `json`
+          which describes how the decrypted secret should be sanitized
+          to be embedded into the config file. For example, this tells
+          to escape the quote `"` character by adding a backslash when
+          replacing a placeholder in a JSON string with a secret
+          containing a quote. Secrets that should not be quoted (with
+          `quote = false`) will not be escaped.
+
+      `options`
+
+      : 2\. Options on how to parse the configuration file
+
+        - attr: The name of the attribute that will be identify a value
+          as identifying a secret, defaults to `_secret`.
+
+        - loadCredential: A boolean determining whether the script
+          should load secrets directly (false) or load them from
+          $CREDENTIALS_DIRECTORY (true), defaults to `false`. In the
+          latter case the output attribute set will contain a
+          `.credentials` attr with the necessary credential list that
+          can be passed to systemd's `LoadCredential=` option.
+
+      `configuration`
+
+      : 3\. Arbitrary value of nested attrset or list. The `generator`
+        function will be applied to it after all secrets - the attrsets
+        containing the `attr` attribute (which is `_secret` by default)
+        - are replaced by uniquely identified placeholders.
+
+        Additional attributes can be added next to `attr` to further
+        customize how the secret whould be embedded:
+
+        - `quote`: If `quote = true`, the default, the content of the
+          secret file will be quoted and embedded following the
+          `escape_style`.
+
+          Otherwise, if `quote = false`, the content of the secret file
+          will be outputted as-is, without quotes. Care should then be
+          taken to make sure the format is compatible with the one from
+          the `generator`. This allows for structured secrets.
+
+      `path`
+
+      : A `string` representing the path where the configuration will be created on the target host.
+
+      # Output
+
+      `output`
+
+      : Attrset containing:
+        - `script`: The bash script that creates the final configuration
+          with embedded secrets in the expected location by replacing
+          all placeholders with the secrets in the configuration file
+          stored in the nix store.
+        - `credentials`: The credential list to give to systemd's
+          `LoadCredential=`. Only available when the `loadCredential`
+          attribute is set to `true` in the `options` attrset.
+
+      # Type
+
+      ```
+      genSecretsReplacement :: Attrset -> Attrset -> a -> String -> Attrset
+      ```
+
+      # Example - JSON Generation
+
+      Assuming the file `/path/to/secret` exists and contains
+      `topsecretpassword1234`, the following function call:
+
+      ```nix
+      genSecretsReplacement {
+        escape_style = "json";
+        generator = (pkgs.formats.json { }).generator;
+      } { } {
+        example = [
+          {
+            not_a_secret = "some value";
+          }
+          {
+            not_a_secret = "some value";
+            relevant = {
+              secret = {
+                _secret = "/path/to/secret";
               };
-            }
-          ];
-        } "/path/to/output.json"
+            };
+          }
+        ];
+      } "/path/to/output.json"
+      ```
 
-        would generate a snippet that, when run, outputs the following
-        JSON file at "/path/to/output.json":
+      would generate a snippet that, when run, outputs the following
+      file at "/path/to/output.json":
 
-        {
-          "example": [
-            {
-              "irrelevant": "not interesting"
-            },
-            {
-              "ignored": "ignored attr",
-              "relevant": {
-                "secret": "topsecretpassword1234"
-              }
+      ```json
+      {
+        "example": [
+          {
+            not_a_secret = "some value";
+          },
+          {
+            not_a_secret = "some value";
+            "relevant": {
+              "secret": "topsecretpassword1234"
             }
-          ]
-        }
+          }
+        ]
+      }
+      ```
+
+      # Example - Structured Secret
 
-      The attribute set { _secret = "/path/to/secret"; } can contain extra
+      The attribute set `{ _secret = "/path/to/secret"; }` can contain extra
       options, currently it accepts the `quote = true|false` option.
 
-      If `quote = true` (default behavior), the content of the secret file will
-      be quoted as a string and embedded.  Otherwise, if `quote = false`, the
-      content of the secret file will be parsed to JSON and then embedded.
+      Assuming the file `/path/to/secret` exists and contains an actual
+      JSON valid value:
 
-      Example:
-        If the file "/path/to/secret" contains the JSON document:
+      ```json
+      [
+        { "a": "topsecretpassword1234" },
+        { "b": "topsecretpassword5678" }
+      ]
+      ```
 
-        [
-          { "a": "topsecretpassword1234" },
-          { "b": "topsecretpassword5678" }
-        ]
+      the following function call:
 
-        genJqSecretsReplacement { } {
-          example = [
-            {
-              irrelevant = "not interesting";
-            }
-            {
-              ignored = "ignored attr";
-              relevant = {
-                secret = {
-                  _secret = "/path/to/secret";
-                  quote = false;
-                };
+      ```nix
+      genSecretsReplacement {
+        escape_style = "json";
+        generator = (pkgs.formats.json { }).generator;
+      } { } {
+        example = [
+          {
+            not_a_secret = "some value";
+          }
+          {
+            not_a_secret = "some value";
+            relevant = {
+              secret = {
+                _secret = "/path/to/secret";
               };
-            }
-          ];
-        } "/path/to/output.json"
+            };
+          }
+        ];
+      } "/path/to/output.json"
+      ```
 
-        would generate a snippet that, when run, outputs the following
-        JSON file at "/path/to/output.json":
+      would generate a snippet that, when run, outputs the following
+      file at "/path/to/output.json":
 
-        {
-          "example": [
-            {
-              "irrelevant": "not interesting"
-            },
-            {
-              "ignored": "ignored attr",
-              "relevant": {
-                "secret": [
-                  { "a": "topsecretpassword1234" },
-                  { "b": "topsecretpassword5678" }
-                ]
-              }
+      ```json
+      {
+        "example": [
+          {
+            not_a_secret = "some value";
+          },
+          {
+            not_a_secret = "some value";
+            "relevant": {
+              "secret": [
+                { "a": "topsecretpassword1234" },
+                { "b": "topsecretpassword5678" }
+              ]
             }
-          ]
-        }
+          }
+        ]
+      }
+      ```
     */
-    genJqSecretsReplacement =
+    genSecretsReplacement =
+      { generator, escape_style }:
       {
         attr ? "_secret",
         loadCredential ? false,
@@ -411,11 +522,37 @@ let
           }
           // set
         ) secretsRaw;
-        stringOrDefault = str: def: if str == "" then def else str;
+
+        # Like `mapAttrsRecursiveCond` but also recurses over lists.
+        mapAttrsRecursiveCond' =
+          cond: f: set:
+          let
+            recurse =
+              path: val:
+              if isAttrs val && cond val then
+                mapAttrs (n: v: recurse (path ++ [ n ]) v) val
+              else if isList val && cond val then
+                imap0 (i: v: recurse (path ++ [ (toString i) ]) v) val
+              else
+                f path val;
+          in
+          recurse [ ] set;
+
+        # Change the _secret values inside the set by the path
+        setWithSecretsReplaced = mapAttrsRecursiveCond' (as: !(isAttrs as && hasAttr attr as)) (
+          path: item:
+          if (isAttrs item && hasAttr attr item) then
+            sanitizePath ".${concatMapStringsSep "." (n: ''"${n}"'') path}"
+          else
+            item
+        ) set;
 
         # Sanitize path to create a valid credential tag (same as in genLoadCredentialForJqSecretsReplacementSnippet)
         sanitizePath =
-          path: lib.stringAsChars (c: if builtins.match "[a-zA-Z0-9_.#=!-]" c != null then c else "_") path;
+          path:
+          "@_secret_${
+            lib.stringAsChars (c: if builtins.match "[@a-zA-Z0-9_.#=!-]" c != null then c else "") path
+          }@";
 
         # Generate credential tag for a given index and path
         credentialTag = index: path: "${toString index}_${sanitizePath (secrets.${path}.${attr})}";
@@ -433,36 +570,20 @@ let
             rm '${output}'
           fi
 
-          inherit_errexit_enabled=0
-          shopt -pq inherit_errexit && inherit_errexit_enabled=1
-          shopt -s inherit_errexit
+          umask 007
+          cp "${generator "${output}.template" setWithSecretsReplaced}" '${output}'
+          chmod ug+w '${output}'
         ''
-        + concatStringsSep "\n" (
-          imap1 (
-            index: name:
-            # We keep variable assignment and export separated to avoid masking the return code of the file access.
-            # With `set -e` this will now fail if a file doesn't exist.
-            ''
-              secret${toString index}=$(<${credentialPath index name})
-              export secret${toString index}
-            '') (attrNames secrets)
-        )
-        + "\n"
-        + "${pkgs.jq}/bin/jq >'${output}' "
-        + escapeShellArg (
-          stringOrDefault (concatStringsSep " | " (
-            imap1 (
-              index: name:
-              "${name} = ($ENV.secret${toString index}${optionalString (!secrets.${name}.quote) " | fromjson"})"
-            ) (attrNames secrets)
-          )) "."
-        )
-        + ''
-           <<'EOF'
-          ${toJSON set}
-          EOF
-          (( ! inherit_errexit_enabled )) && shopt -u inherit_errexit
-        '';
+        + (concatStringsSep "\n" (
+          imap1 (index: name: ''
+            ${pkgs.replace-secret}/bin/replace-secret \
+              "${sanitizePath name}" \
+              ${credentialPath index name} \
+              '${output}' \
+              --quote_style=${escape_style} \
+              ${optionalString secrets.${name}.quote "--quote"}
+          '') (attrNames secrets)
+        ));
 
         /*
           Generates a list of systemd LoadCredential entries if loadCredential was set,
diff --git a/nixos/tests/utils/default.nix b/nixos/tests/utils/default.nix
index fdcf766ffbac..f96b4444dd29 100644
--- a/nixos/tests/utils/default.nix
+++ b/nixos/tests/utils/default.nix
@@ -5,5 +5,6 @@
 
 {
   genJqSecretsReplacement = runTest ./genJqSecretsReplacement.nix;
+  genSecretsReplacement = runTest ./genSecretsReplacement.nix;
   mkStateRevisionOption = callPackage ./mkStateRevisionOption.nix { };
 }
diff --git a/nixos/tests/utils/genJqSecretsReplacement.nix b/nixos/tests/utils/genJqSecretsReplacement.nix
index 0b99cb5d2612..7aa22c306cee 100644
--- a/nixos/tests/utils/genJqSecretsReplacement.nix
+++ b/nixos/tests/utils/genJqSecretsReplacement.nix
@@ -2,12 +2,19 @@
 
 let
   secretA = pkgs.writeText "secretA" "AAAAA";
-  secretJSON = pkgs.writeText "secretA" (
+  secretB = pkgs.writeText "secretB" ''AAA"BB'CC"\n $1 . $a ? $$ \"\\" \\ ''${value} DD'EE'';
+  secretJSON = pkgs.writeText "secretJSON" (
     builtins.toJSON [
       { "a" = "topsecretpassword1234"; }
       { "b" = "topsecretpassword5678"; }
     ]
   );
+  secretJSONB = pkgs.writeText "secretJSONB" (
+    builtins.toJSON [
+      { "my \\ super \" '' \n secret" = "topsecretpassword1234"; }
+      { "b" = ''AAA"BB'CC"\n $1 . $a ? $$ \"\\" \\ ''${value} DD'EE''; }
+    ]
+  );
 
   tests = {
     simple = {
@@ -41,6 +48,30 @@ let
       };
     };
 
+    simpleWithQuotes = {
+      set = {
+        example = [
+          {
+            "my \\ super \" '' \n secret" = {
+              _secret = secretA;
+            };
+            "AAA\"BB'CC\"\n $1 . $a ? $$ \"\\\" \\ ''\${value} DD'EE" = {
+              _secret = secretB;
+            };
+          }
+        ];
+      };
+      expect = {
+        example = [
+          {
+            "my \\ super \" '' \n secret" = "AAAAA";
+            "AAA\"BB'CC\"\n $1 . $a ? $$ \"\\\" \\ ''\${value} DD'EE" =
+              ''AAA"BB'CC"\n $1 . $a ? $$ \"\\" \\ ''${value} DD'EE'';
+          }
+        ];
+      };
+    };
+
     structured = {
       set = {
         example = [
@@ -76,6 +107,21 @@ let
       };
     };
 
+    structuredWithQuotes = {
+      set = {
+        secret = {
+          _secret = secretJSONB;
+          quote = false;
+        };
+      };
+      expect = {
+        secret = [
+          { "my \\ super \" '' \n secret" = "topsecretpassword1234"; }
+          { "b" = ''AAA"BB'CC"\n $1 . $a ? $$ \"\\" \\ ''${value} DD'EE''; }
+        ];
+      };
+    };
+
     loadCredentials = {
       set = {
         example = [
@@ -165,6 +211,7 @@ in
             except Exception:
                 print(f"raw file: {gotRaw}")
                 raise
+            print(gotRaw)
             print(got)
             with open("${expect}", "r") as file:
                 expect = json.loads(file.read())
diff --git a/nixos/tests/utils/genSecretsReplacement.nix b/nixos/tests/utils/genSecretsReplacement.nix
new file mode 100644
index 000000000000..deaaaf332aba
--- /dev/null
+++ b/nixos/tests/utils/genSecretsReplacement.nix
@@ -0,0 +1,200 @@
+{
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  secretA = pkgs.writeText "secretA" "AAAAA";
+  secretB = pkgs.writeText "secretB" ''AAA"BB'CC"\n $1 $a $$ \"\\" \\ ''${value} DD'EE'';
+  secretStructured = pkgs.writeText "secretStructured" ''
+    "aaa"
+    B="bbb"
+  '';
+  secretStructuredB = pkgs.writeText "secretStructured" ''
+    "aaa \" \n $1 $a $$ ' ''${value}"
+    B="bbb \" \n $1 $a $$ ' ''${value}"
+  '';
+
+  tests = {
+    simple = {
+      escape_style = "key_value";
+      generator = (pkgs.formats.keyValue { }).generate;
+      set = {
+        A = {
+          _secret = secretA;
+        };
+        B = true;
+      };
+      expect = {
+        A = "AAAAA";
+        B = true;
+      };
+    };
+
+    simpleWithQuotes = {
+      escape_style = "key_value";
+      generator = (pkgs.formats.keyValue { }).generate;
+      set = {
+        A = {
+          _secret = secretA;
+        };
+        "AAA\"BB'CC\" $1 . $a ? $$ \"\\\" \\ ''\${value} DD'EE" = {
+          _secret = secretB;
+        };
+      };
+      expect = {
+        A = "AAAAA";
+        # We cannot include newlines in the keys and values because these are not handled by the configuration format.
+        "AAA\"BB'CC\" $1 . $a ? $$ \"\\\" \\ ''\${value} DD'EE" =
+          ''AAA"BB'CC"\n $1 $a $$ \"\\" \\ ''${value} DD'EE'';
+      };
+    };
+
+    # It's a weird test since no one would ever want to do this
+    # but this tests shows that quoting is indeed avoided for
+    # structured secrets.
+    structured = {
+      escape_style = "key_value";
+      generator = (pkgs.formats.keyValue { }).generate;
+      set = {
+        A = {
+          _secret = secretStructured;
+          quote = false;
+        };
+      };
+      expect = {
+        A = "aaa";
+        B = "bbb";
+      };
+    };
+
+    structuredWithQuotes = {
+      escape_style = "key_value";
+      generator = (pkgs.formats.keyValue { }).generate;
+      set = {
+        "my \\ super \" '' secret" = {
+          _secret = secretStructuredB;
+          quote = false;
+        };
+      };
+      expect = {
+        "my \\ super \" '' secret" = "aaa \" \n $1 $a $$ ' \${value}";
+        B = "bbb \" \n $1 $a $$ ' \${value}";
+      };
+    };
+  };
+
+  mkScript =
+    utils: name: test:
+    utils.genSecretsReplacement {
+      inherit (test) escape_style generator;
+    } { inherit (test) loadCredential; } test.set "/etc/genJqTest-${name}/config";
+
+  allTests = lib.listToAttrs (
+    lib.flatten (
+      lib.mapAttrsToList (name: test: [
+        (lib.nameValuePair name (
+          test
+          // {
+            loadCredential = false;
+          }
+        ))
+        (lib.nameValuePair "${name}_loadCredential" (
+          test
+          // {
+            loadCredential = true;
+          }
+        ))
+      ]) tests
+    )
+  );
+in
+{
+  name = "utils-genSecretsReplacement";
+  meta.maintainers = [ pkgs.lib.maintainers.ibizaman ];
+
+  nodes.machine =
+    { lib, utils, ... }:
+    {
+      users.users.other = {
+        isSystemUser = true;
+        group = "other";
+      };
+      users.groups.other = { };
+
+      systemd.tmpfiles.settings = lib.mapAttrs (name: test: {
+        "/etc/genJqTest-${name}" = {
+          d = {
+            user = if test.loadCredential then "other" else "root";
+            # Makes sure this works with restrictive permissions.
+            mode = "0700";
+          };
+        };
+      }) allTests;
+
+      systemd.services = lib.mapAttrs' (
+        name: test:
+        let
+          secretsReplacement = mkScript utils name test;
+        in
+        lib.nameValuePair "genJqTest-${name}" {
+          wantedBy = [ "multi-user.target" ];
+          serviceConfig = {
+            Type = "oneshot";
+            RemainAfterExit = true;
+            LoadCredential = lib.mkIf test.loadCredential secretsReplacement.credentials;
+            User = lib.mkIf test.loadCredential "other";
+          };
+          script = "echo 'Done generating files'";
+          preStart = secretsReplacement.script;
+        }
+      ) allTests;
+    };
+
+  testScript = ''
+    import json
+    machine.start()
+
+    def parse(raw):
+        content = {}
+        for line in raw.splitlines():
+            split = line.split("=")
+            if len(split) == 2:
+                key = split[0]
+                value = split[1]
+                if len(value) >= 2 and value[0] == '"' and value[-1] == '"':
+                    value = json.loads(value)
+                elif value == "true":
+                    value = True
+                elif value == "false":
+                    value = False
+                content[key] = value
+        return content
+  ''
+  + lib.concatStringsSep "\n" (
+    lib.mapAttrsToList (
+      name: test:
+      let
+        expect = pkgs.writeText "expect" (builtins.toJSON test.expect);
+      in
+      ''
+        with subtest("${name}"):
+            machine.wait_for_unit("genJqTest-${name}.service")
+            gotRaw = machine.succeed("cat /etc/genJqTest-${name}/config")
+            try:
+                got = parse(gotRaw)
+            except Exception:
+                print(f"raw file: {gotRaw}")
+                raise
+            print(gotRaw)
+            print(got)
+            with open("${expect}", "r") as file:
+                expect = json.loads(file.read())
+            if got != expect:
+                raise Exception(f"Unexpected file:\ngot={got}\n!=\nexpect={expect}")
+      ''
+    ) allTests
+  );
+
+}
diff --git a/pkgs/by-name/re/replace-secret/replace-secret.py b/pkgs/by-name/re/replace-secret/replace-secret.py
index 30ff41d491ba..970e6586b752 100755
--- a/pkgs/by-name/re/replace-secret/replace-secret.py
+++ b/pkgs/by-name/re/replace-secret/replace-secret.py
@@ -1,15 +1,23 @@
 #!/usr/bin/env python
 
 import argparse
-from argparse import RawDescriptionHelpFormatter
+import json
+from argparse import BooleanOptionalAction, RawDescriptionHelpFormatter
 
 description = """
 Replace a string in one file with a secret from a second file.
 
 Since the secret is read from a file, it won't be leaked through
 '/proc/<pid>/cmdline', unlike when 'sed' or 'replace' is used.
+
+Newline characters (\\n) at the end of the secret are removed.
 """
 
+styles = [
+    'json',
+    'key_value',
+]
+
 parser = argparse.ArgumentParser(
     description=description,
     formatter_class=RawDescriptionHelpFormatter
@@ -17,11 +25,23 @@ parser = argparse.ArgumentParser(
 parser.add_argument("string_to_replace", help="the string to replace")
 parser.add_argument("secret_file", help="the file containing the secret")
 parser.add_argument("file", help="the file to perform the replacement on")
+parser.add_argument("--quote", help="whether to quote and escape the secret", default=False, action=BooleanOptionalAction)
+parser.add_argument("--quote_style", help="the quoting scheme used", choices=styles, default='json')
 args = parser.parse_args()
 
 with open(args.secret_file) as sf, open(args.file, 'r+') as f:
     old = f.read()
     secret = sf.read().strip("\n")
+
+    if args.quote_style == "key_value":
+        # No quoting before nor after
+        pass
+    elif args.quote_style == "json":
+        # JSON secrets are always quoted so we must replace the quotes too
+        args.string_to_replace = f"\"{args.string_to_replace}\""
+        if args.quote:
+            secret = json.dumps(secret)
+
     new_content = old.replace(args.string_to_replace, secret)
     f.seek(0)
     f.write(new_content)
