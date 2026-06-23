From: "Yuriy Taraday" <yuriy.taraday@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reapply "pkgs-lib/formats: Use .attrs.json directly for TOML"
Date: Tue, 23 Jun 2026 14:55:32 +0000
Message-ID: <534615.patch.f995f8cca862@nixpkgs.nixlore.dev>
In-Reply-To: <534615@nixpkgs.nixlore.dev>
References: <534615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534615/commits/f995f8cca8626505c376206a374e4af1bf39735a
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 36709df191533428cd19549dbca85c92fb0dffc4.
---
 pkgs/pkgs-lib/formats.nix                |  6 ++----
 pkgs/pkgs-lib/formats/json2x/src/main.rs | 20 +++++++++++++++++---
 pkgs/pkgs-lib/tests/formats.nix          |  5 +++++
 3 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index ef7d104f20e4..98750c6c2ad2 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -477,14 +477,12 @@ optionalAttrs allowAliases aliases
           runCommand name
             {
               nativeBuildInputs = [ json2x ];
-              value = builtins.toJSON value;
+              inherit value;
               preferLocalBuild = true;
               __structuredAttrs = true;
             }
             ''
-              valuePath="$TMPDIR/value"
-              printf "%s" "$value" > "$valuePath"
-              json2x toml "$valuePath" "$out"
+              json2x toml --unwrap value "$NIX_ATTRS_JSON_FILE" "$out"
             ''
         ) { };
 
diff --git a/pkgs/pkgs-lib/formats/json2x/src/main.rs b/pkgs/pkgs-lib/formats/json2x/src/main.rs
index b9025c67f42a..e3e71e584af0 100644
--- a/pkgs/pkgs-lib/formats/json2x/src/main.rs
+++ b/pkgs/pkgs-lib/formats/json2x/src/main.rs
@@ -10,6 +10,9 @@ use argh::{FromArgValue, FromArgs};
 /// Convert a JSON file to another format
 #[derive(FromArgs)]
 struct Args {
+    /// convert only value of this attribute
+    #[argh(option)]
+    unwrap: Option<String>,
     /// format of the output file, possible values: toml
     #[argh(positional)]
     format: Format,
@@ -29,16 +32,27 @@ enum Format {
 fn main() -> anyhow::Result<()> {
     let args: Args = argh::from_env();
 
-    let input = read_to_string(&args.input)
+    let json_text = read_to_string(&args.input)
         .with_context(|| format!("failed to read {}", args.input.display()))?;
-    let input: serde_json::Value = serde_json::from_str(&input)
+    let parsed_json: serde_json::Value = serde_json::from_str(&json_text)
         .with_context(|| format!("failed to parse {}", args.input.display()))?;
+    let output_value = if let Some(unwrap_key) = args.unwrap {
+        parsed_json
+            .as_object()
+            .ok_or_else(|| anyhow::anyhow!("{} does not contain an object", args.input.display()))?
+            .get(&unwrap_key)
+            // The key is missing from structured attrs when the value is null, treat missing value as Value::Null.
+            .unwrap_or(&serde_json::Value::Null)
+    } else {
+        &parsed_json
+    };
     let mut output = File::create(&args.output)
         .with_context(|| format!("failed to create {}", args.output.display()))?;
 
     match args.format {
         Format::Toml => {
-            let content = toml::to_string(&input).context("failed to serialize value to toml")?;
+            let content =
+                toml::to_string(output_value).context("failed to serialize value to toml")?;
             output
                 .write_all(content.as_bytes())
                 .with_context(|| format!("failed to write to {}", args.output.display()))?;
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index ee6d817287c2..1b10f1361038 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -845,6 +845,11 @@ runBuildTests {
     '';
   };
 
+  tomlNull = shouldFail {
+    format = formats.toml { };
+    input = null;
+  };
+
   cdnAtoms = shouldPass {
     format = formats.cdn { };
     input = {
