From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] nixos-vars: pass both labels and descriptions to prompt scripts
Date: Wed, 29 Jul 2026 18:52:22 +0000
Message-ID: <547171.patch.09710c3bcbe9@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/09710c3bcbe9c26742f53ede57b536ebe6841ee5
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix               | 17 ++++++-------
 pkgs/by-name/ni/nixos-vars/README.md          | 25 +++++++++++--------
 .../nixos-vars/example/config/backend-age.nix |  5 +++-
 .../example/config/backend-prompt.nix         | 12 ++++++---
 .../ni/nixos-vars/example/config/default.nix  |  3 ++-
 .../ni/nixos-vars/src/nix_vars/config.py      |  4 ++-
 .../ni/nixos-vars/src/nix_vars/exec.py        |  6 +++--
 .../nixos-vars/src/nix_vars/nix/jsonify.nix   |  7 +++++-
 8 files changed, 50 insertions(+), 29 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 358e55a28d8b..0369c641f2f8 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -233,8 +233,9 @@ let
         };
 
         script = delayedPackage ''
-          Given $1=prompt_type and $2=prompt_text, the script runs the prompt
-          by the user, then saves respective value to $out.
+          Given $1=prompt_type, $2=prompt_label, and optionally
+          $3=prompt_description, the script runs the prompt by the user, then
+          saves respective value to $out.
         '';
       };
     }
@@ -244,20 +245,18 @@ let
     { name, ... }:
     {
       options = {
-        name = lib.mkOption {
-          description = "The name of the backend.";
+        label = lib.mkOption {
+          description = "The label to attach to the prompt.";
           type = lib.types.str;
-          readOnly = true;
           default = name;
         };
 
         description = lib.mkOption {
           description = ''
-            The description of the prompted value
+            An optional longer description of the prompted value.
           '';
-          type = lib.types.str;
-          default = name;
-          defaultText = "Name of the prompt";
+          type = lib.types.nullOr lib.types.str;
+          default = null;
           example = "SSH private key";
         };
 
diff --git a/pkgs/by-name/ni/nixos-vars/README.md b/pkgs/by-name/ni/nixos-vars/README.md
index 010c1f62e53e..e897140125fb 100644
--- a/pkgs/by-name/ni/nixos-vars/README.md
+++ b/pkgs/by-name/ni/nixos-vars/README.md
@@ -87,6 +87,7 @@ Generators can depend on other generators. The inputs for a given generator will
             pkgs.cowsay
           ]
         }"
+
         cat $in/example/example | cowsay > $out/derived
       '';
   };
@@ -115,7 +116,8 @@ It is often useful for generators to allow human (or otherwise external) input.
 {
   vars = {
     prompts.name = {
-      description = "Your name";
+      label = "Your name";
+      description = "The person to address the greeting to";
       type = "line";
       backend = "plain";
     };
@@ -147,21 +149,22 @@ Before jumping in to the more complex idea of generator backends, we'll go over
     pkgs:
     pkgs.writeScript "simple-prompt" ''
       #!/bin/sh
-      export PATH="${
-        lib.makeBinPath [
-          pkgs.coreutils
-          pkgs.cowsay
-        ]
-      }"
+      export PATH="${lib.makeBinPath [ pkgs.coreutils ]}"
+
+      prompt="$2"
+      if [[ ! -z "$3" ]]; then
+        prompt="$prompt ($3)"
+      fi
+
       if [[ "$1" == "line" ]]; then
-        read -rp "$2: " text
+        read -rp "$prompt: " text
         echo -n "$text" > "$out"
       elif [[ "$1" == "hidden" ]]; then
-        read -srp "$2: " text
+        read -srp "$prompt: " text
         echo ""
         echo -n "$text" > "$out"
       elif [[ "$1" == "multiline" ]]; then
-        echo "<$2>" > "$out"
+        echo "<$prompt>" > "$out"
         $EDITOR "$out"
       else
         exit 1
@@ -170,7 +173,7 @@ Before jumping in to the more complex idea of generator backends, we'll go over
 }
 ```
 
-That's about it! One thing to note is that prompt (and by extension, generator) backends will not be sandboxed (unlike generator scripts). Be careful with what backends you pass to the CLI!
+That's about it! The script receives the type of prompt as its first argument, the label of the prompt as the second, and an optional description as the third. One thing to note is that prompt (and by extension, generator) backends will not be sandboxed (unlike generator scripts). Be careful with what backends you pass to the CLI!
 
 ## Generator backends
 
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
index c2d5a6f77e12..91f72a665584 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-age.nix
@@ -32,7 +32,10 @@ let
       ageJSONConfig = pkgs.writeText "age.json" (builtins.toJSON ageNixConfig);
       scriptSource = builtins.readFile ./backend-age.py;
       raw = pkgs.writers.writePython3Bin "vars-age-backend" {
-        flakeIgnore = [ "W191" ];
+        flakeIgnore = [
+          "W191"
+          "E501"
+        ];
       } scriptSource;
     in
     lib.getExe (
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix b/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
index 07aa1aac5226..061fd63260b0 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/backend-prompt.nix
@@ -13,15 +13,21 @@ in
     defaultPromptBackend = "simple";
     promptBackends.simple.script = mkScript "prompt" ''
       out=''${out:?} # Make shellcheck happy
+
+      prompt="$2"
+      if [[ ! -z "$3" ]]; then
+        prompt="$prompt ($3)"
+      fi
+
       if [[ "$1" == "line" ]]; then
-        read -rp "$2: " text
+        read -rp "$prompt: " text
         echo -n "$text" > "$out"
       elif [[ "$1" == "hidden" ]]; then
-        read -srp "$2: " text
+        read -srp "$prompt: " text
         echo ""
         echo -n "$text" > "$out"
       elif [[ "$1" == "multiline" ]]; then
-        echo "<$2>" > "$out"
+        echo "<$prompt>" > "$out"
         $EDITOR "$out"
       else
         exit 1
diff --git a/pkgs/by-name/ni/nixos-vars/example/config/default.nix b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
index 0bd32e224bb7..babfda8ec222 100644
--- a/pkgs/by-name/ni/nixos-vars/example/config/default.nix
+++ b/pkgs/by-name/ni/nixos-vars/example/config/default.nix
@@ -19,7 +19,8 @@
     age.ssh.target = "root@lapetus.overlay.moonythm.dev";
     age.ssh.identity = "/home/moon/.ssh/id_ed25519";
 
-    prompts.example.description = "Your name";
+    prompts.example.label = "Your name";
+    prompts.example.description = "the person to address the greeting to";
     prompts.example.type = "multiline";
 
     generators.example = {
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
index d62c4ea013a6..2dd96599211c 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/config.py
@@ -15,13 +15,15 @@ class VarsPromptBackend:
 @dataclass
 class VarsPrompt:
     name: str
-    description: str
+    label: str
+    description: Optional[str]
     backend: str
     type: str  # There's probably a way to type this properly..
 
     def from_jsom(name: str, json: Any) -> Self:
         return VarsPrompt(
             name=name,
+            label=json["label"],
             description=json["description"],
             backend=json["backend"],
             type=json["type"],
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
index 7d1f3fe0cca1..de7764908780 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/exec.py
@@ -226,13 +226,15 @@ def run_prompt(config: VarsConfig, prompt: VarsPrompt, out: Path):
     try:
         env = os.environ.copy()
         env["out"] = out
+        command = [binary, prompt.type, prompt.label]
+        if prompt.description:
+            command.append(prompt.description)
         subprocess.run(
-            [binary, prompt.type, prompt.description],
+            command,
             env=env,
             check=True,
         )
     except subprocess.CalledProcessError as e:
-        print()
         raise VarsError(
             f"Error running prompt '{prompt.name}' via the '{backend.name}' backend:\n{e.stderr}"
         )
diff --git a/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix b/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
index 55bdf20e5c2e..ca3a3d3fbcbf 100644
--- a/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
+++ b/pkgs/by-name/ni/nixos-vars/src/nix_vars/nix/jsonify.nix
@@ -66,7 +66,12 @@ else
     }) cfg.promptBackends;
 
     prompts = lib.mapAttrs (_: prompt: {
-      inherit (prompt) description type backend;
+      inherit (prompt)
+        label
+        description
+        type
+        backend
+        ;
     }) cfg.prompts;
 
     generatorBackends = lib.mapAttrs (_: backend: {
