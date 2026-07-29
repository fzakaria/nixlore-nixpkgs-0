From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nixos-secrets: add an example of how one can tack structured IDs on top of the existing module
Date: Wed, 29 Jul 2026 18:52:45 +0000
Message-ID: <547171.patch.042be5d876ef@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/042be5d876ef7b96d93c12752cca4c0876c239a4
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../example/common/backend-age.nix            |   9 +-
 .../example/structured-ids/README.md          |   1 +
 .../example/structured-ids/default.nix        | 110 ++++++++++++++++++
 .../example/structured-ids/module.nix         |  31 +++++
 4 files changed, 148 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/structured-ids/README.md
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
 create mode 100644 pkgs/by-name/ni/nixos-secrets/example/structured-ids/module.nix

diff --git a/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
index a7cc421e1b0e..40497aea7135 100644
--- a/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-secrets/example/common/backend-age.nix
@@ -11,10 +11,13 @@ let
   ageNixConfig = {
     generators = lib.pipe config.secrets.generators [
       (lib.filterAttrs (_: generator: generator.backend == "age"))
-      (lib.mapAttrs (
+      (lib.mapAttrs' (
         _: generator: {
-          inherit (generator.age) publicKeys;
-          identity = { inherit (generator.age.identity) target host; };
+          inherit (generator) name;
+          value = {
+            inherit (generator.age) publicKeys;
+            identity = { inherit (generator.age.identity) target host; };
+          };
         }
       ))
     ];
diff --git a/pkgs/by-name/ni/nixos-secrets/example/structured-ids/README.md b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/README.md
new file mode 100644
index 000000000000..0e80203b9264
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/README.md
@@ -0,0 +1 @@
+This directory shows a proof of concept of one way to tack structured IDs on top of the existing NixOS module. Do note that a more advanced solution would be writing a completely new Nix(OS) module together with its own `jsonify`-esque function that handles the ID generation.
diff --git a/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
new file mode 100644
index 000000000000..f387d14fc26c
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/default.nix
@@ -0,0 +1,110 @@
+{
+  config,
+  lib,
+  modulesPath,
+  ...
+}:
+let
+  hashId = config.secrets.idHasher;
+in
+{
+  imports = [
+    "${modulesPath}/security/secrets.nix"
+    ../common/backend-plain.nix
+    ../common/backend-prompt.nix
+    ../common/backend-age.nix
+    ./module.nix
+  ];
+
+  secrets = {
+    age.publicKeys = [
+      "age13ar5t7vvsssmckjhjtngy3p5y0v4k896ecjrxveql9ysu8gxhe9sdar3k3" # Host
+      "age195x33zrqzppjfnj2rjjlq3z8s64r5zlwe6rcywm9zu6agf449pmqdslyat" # Target
+    ];
+
+    age.identity.host = ../common/key-host.txt;
+    age.identity.target = ../common/key-target.txt;
+
+    # I should probably set these to something else... These are the values I
+    # used while testing things
+    age.ssh.target = "root@lapetus.overlay.moonythm.dev";
+    age.ssh.identity = "/home/moon/.ssh/id_ed25519";
+
+    prompts.example.label = "Your name";
+    prompts.example.description = "the person to address the greeting to";
+    prompts.example.type = "multiline";
+
+    generators.example = {
+      id = {
+        group = "first";
+        name = "example";
+      };
+
+      prompts = [ "example" ];
+      files.example = { };
+      script =
+        pkgs:
+        pkgs.writeScript "gen-example" ''
+          #!/bin/sh
+          export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+          echo "Hewwo $(cat "$prompts/example")!" > "$out/example"
+        '';
+    };
+
+    generators.derived =
+      let
+        dep = hashId {
+          group = "first";
+          name = "example";
+        };
+      in
+      {
+        id = {
+          group = "first";
+          name = "derived";
+        };
+
+        backend = "age";
+        dependencies = [ dep ];
+
+        files.derived = { };
+        script =
+          pkgs:
+          pkgs.writeScript "gen-derived" ''
+            #!/bin/sh
+            export PATH="${
+              lib.makeBinPath [
+                pkgs.coreutils
+                pkgs.cowsay
+              ]
+            }"
+            cat $in/${dep}/example | cowsay > $out/derived
+          '';
+      };
+
+    generators.derivedPlain =
+      let
+        dep = hashId {
+          group = "first";
+          name = "derived";
+        };
+      in
+      {
+        id = {
+          group = "second";
+          name = "derived";
+        };
+
+        dependencies = [ dep ];
+
+        files.derived = { };
+        script =
+          pkgs:
+          pkgs.writeScript "gen-derived-plain" ''
+            #!/bin/sh
+            export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+            cat $in/${dep}/derived > $out/derived
+          '';
+      };
+  };
+}
diff --git a/pkgs/by-name/ni/nixos-secrets/example/structured-ids/module.nix b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/module.nix
new file mode 100644
index 000000000000..7ef0d3c180a8
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-secrets/example/structured-ids/module.nix
@@ -0,0 +1,31 @@
+{ lib, ... }:
+let
+  hashId = id: toString (builtins.hashString "md5" (builtins.toJSON id));
+in
+{
+  options.secrets.idHasher = lib.mkOption {
+    type = lib.types.functionTo lib.types.str;
+    default = hashId;
+    readOnly = true;
+  };
+
+  options.secrets.generators = lib.mkOption {
+    type = lib.types.attrsOf (
+      lib.types.submodule (
+        { config, ... }:
+        {
+          options.id = lib.mkOption {
+            type = lib.types.json;
+            description = "A freeform ID that can be used to identify the generator";
+            example = {
+              foo = 1;
+              goo = 2;
+            };
+          };
+
+          config.name = hashId config.id;
+        }
+      )
+    );
+  };
+}
