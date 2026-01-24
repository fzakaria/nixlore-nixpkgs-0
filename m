From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] formats.xenLight: init
Date: Sat, 24 Jan 2026 06:46:26 +0000
Message-ID: <483278.patch.0c6aaa05c9b5@nixpkgs.nixlore.dev>
In-Reply-To: <483278@nixpkgs.nixlore.dev>
References: <483278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483278/commits/0c6aaa05c9b56021d2b0856ada5858a4907d733b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../development/settings-options.section.md   |  35 ++++
 nixos/doc/manual/redirects.json               |   3 +
 pkgs/pkgs-lib/formats.nix                     | 158 ++++++++++++++++++
 3 files changed, 196 insertions(+)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index f3257a56d71b..d8056e31af8b 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -498,6 +498,41 @@ have a predefined type and string generator already declared under
 
     :   Creates PHP array that contains both indexed and associative values. For example, `lib.mkMixedArray [ "hello" "world" ] { "nix" = "is-great"; }` returns `['hello', 'world', 'nix' => 'is-great']`
 
+`pkgs.formats.xenLight { type ? "cfg" }` []{#pkgs-formats-xenLight}
+
+:   A function taking an attribute set with values and returning a set with Xen Project Hypervisor-specific attributes `type` and `generate` as specified [below](#pkgs-formats-result).
+
+:   The `generate` function produces a minified, one-line configuration file.
+
+:   It is important to note that this function may not always produce parseable `libxenlight` configuration files. While it complies with the syntax requirements as defined in the {manpage}`xl.cfg(5)` documentation, Xen has some undocumented parsing quirks regarding the order of `SPECSTRING` key-value pairs. These quirks are most notable with `DISK_SPEC_STRING`, but a workaround for such ordering issues is to simply define values for keys that require a specific order as a preformatted string instead of an attribute set.
+
+:   For instance, the following disk configuration will produce `disk=["access=ro,vdev=hdc,devtype=cdrom,format=raw,target=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-image.iso"]`, which *should* be valid (as none of the parameters are [Positional Parameters](https://xenbits.xen.org/docs/unstable/man/xl-disk-configuration.5.html#Positional-Parameters)), but will fail, as `libxenlight` requires `format` to be the first attribute.
+    ```nix
+    {
+      disk = [
+        {
+          format = "raw";
+          vdev = "hdc";
+          access = "ro";
+          devtype = "cdrom";
+          target = "${imageFile}";
+        }
+      ];
+    }
+    ```
+    This can be resolved by using a preformatted string instead of an attribute set:
+    ```nix
+    {
+      disk = [
+        "format=raw,vdev=hdc,access=ro,devtype=cdrom,target=${imageFile}"
+      ];
+    }
+    ```
+
+    `type`
+
+    :   A variable to determine if the function is parsing `xl.cfg` (The system-wide `xl` configuration) or `xl.conf` (Per-domain definitions). Setting this variable to anything other than `cfg` or `conf` is invalid.
+
 []{#pkgs-formats-result}
 These functions all return an attribute set with these values:
 
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 996fc3297f6d..4c8e1246da27 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1974,6 +1974,9 @@
   "pkgs-formats-php": [
     "index.html#pkgs-formats-php"
   ],
+  "pkgs-formats-xenLight": [
+    "index.html#pkgs-formats-xenLight"
+  ],
   "pkgs-formats-result": [
     "index.html#pkgs-formats-result"
   ],
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index a2ad5691d5ad..510fc3219d15 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1,12 +1,18 @@
 { lib, pkgs }:
 let
   inherit (lib)
+    all
+    assertOneOf
     boolToString
+    concatLists
+    concatMapStringsSep
+    concatStrings
     concatStringsSep
     escape
     filterAttrs
     flatten
     hasPrefix
+    hasSuffix
     id
     isAttrs
     isBool
@@ -21,6 +27,8 @@ let
     optionalAttrs
     optionalString
     pipe
+    removePrefix
+    removeSuffix
     singleton
     strings
     toPretty
@@ -30,6 +38,7 @@ let
     ;
 
   inherit (lib.generators)
+    mkKeyValueDefault
     mkLuaInline
     mkValueStringDefault
     toGitINI
@@ -1076,4 +1085,153 @@ optionalAttrs allowAliases aliases
       generate = name: value: jsonFormat.generate name (mapAttrs (_: transform) value);
     };
 
+  # The Xen Project Hypervisor's `xl` configuration syntax.
+  # Useful for the entire Xen module and declarative VM configurations.
+  # https://xenbits.xen.org/docs/unstable/man/xl.cfg.5.html
+  # https://xenbits.xen.org/docs/unstable/man/xl.conf.5.html
+  xenLight =
+    {
+      type ? "cfg",
+    }:
+    assert assertOneOf "pkgs.formats.xenLight's 'type' attribute" type [
+      "cfg"
+      "conf"
+    ];
+    {
+      type =
+        let
+          valueType =
+            oneOf [
+              bool
+              float
+              int
+              path
+              str
+              (listOf valueType)
+              (listOf (attrsOf valueType))
+            ]
+            // {
+              description = "xl.${type} value";
+            };
+        in
+        attrsOf valueType;
+      generate =
+        let
+          # Modified version of lib.generators.toKeyValue that does not use
+          # newlines and parses Xen's `SPEC` and `SPEC_STRING` value types.
+          generator =
+            let
+              # This function prevents standardisedString from adding extra quotes to SPECs and SPEC_STRINGs.
+              escapedString = mapAttrs (name: value: if (isString value) then "{${value}}" else value);
+
+              # This function:
+              # - Converts our native `true` and `false` types to numeric booleans,
+              # - Adds quotes to strings that aren't lists or escaped with '{}'.
+              standardisedString =
+                v:
+                if isString v then
+                  if ((hasPrefix "[" v) && (hasSuffix "]" v)) then
+                    v
+                  else if ((hasPrefix "{" v) && (hasSuffix "}" v)) then
+                    removePrefix "{" (removeSuffix "}" v)
+                  else
+                    ''"${v}"''
+                else if v then
+                  1
+                else if !v then
+                  0
+                else
+                  v;
+
+              mkKeyValue = mkKeyValueDefault { } "=";
+
+              mkConfig =
+                {
+                  semicolon,
+                  quotes,
+                }:
+                k: v:
+                optionalString quotes ''"''
+                + (mkKeyValue k (standardisedString v))
+                + optionalString quotes ''"''
+                + optionalString semicolon ";";
+
+              mkConfigFile =
+                {
+                  semicolon ? true,
+                  quotes ? false,
+                }:
+                k: v: [
+                  (mkConfig { inherit semicolon quotes; } k (
+                    let
+                      specString = concatStringsSep "," (
+                        flatten (
+                          map (
+                            val:
+                            (concatStringsSep "" (
+                              [ ''"'' ]
+                              ++ [
+                                (concatStringsSep "," (
+                                  flatten (
+                                    mapAttrsToList (mkConfigFile {
+                                      semicolon = false;
+                                    }) (escapedString val)
+                                  )
+                                ))
+                              ]
+                              ++ [ ''"'' ]
+                            ))
+                          ) v
+                        )
+                      );
+
+                      spec = concatStringsSep "," (
+                        map (
+                          val:
+                          (concatStringsSep "" (
+                            flatten (
+                              map (
+                                val2:
+                                [ "[" ]
+                                ++ [
+                                  (concatStringsSep "," (
+                                    flatten (
+                                      mapAttrsToList (mkConfigFile {
+                                        semicolon = false;
+                                        quotes = true;
+                                      }) (escapedString val2)
+                                    )
+                                  ))
+                                ]
+                                ++ [ "]" ]
+                              ) val
+                            )
+                          ))
+                        ) v
+                      );
+
+                      standard = concatMapStringsSep "," standardisedString v;
+
+                      keyValuePairs =
+                        if (all isAttrs v) then
+                          specString
+                        else if (all isList v) then
+                          spec
+                        else if (all (!isAttrs) v) then
+                          standard
+                        else
+                          throw "pkgs.formats.xenLight: lists must include only attribute sets (SPEC_STRING), only lists (SPEC), or only simple types.";
+                    in
+                    if isList v then "[${keyValuePairs}]" else v
+                  ))
+                ];
+            in
+            attrs:
+            (removeSuffix ";" (
+              concatStrings (concatLists (mapAttrsToList (name: value: mkConfigFile { } name value) attrs))
+            ))
+            + "\n";
+        in
+        name: value: pkgs.writeText name (generator value);
+    };
 }
