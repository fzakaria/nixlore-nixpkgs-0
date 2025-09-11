From: "Bert Proesmans" <bert.proesmans@e-powerinternational.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Recipe preparation for landing 1.542.1
Date: Thu, 11 Sep 2025 16:34:55 +0000
Message-ID: <442084.patch.872cb44b8b92@nixpkgs.nixlore.dev>
In-Reply-To: <442084@nixpkgs.nixlore.dev>
References: <442084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442084/commits/872cb44b8b92b73f0c163f5df1a9f5c2c1ad8323
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/windmill/package.nix          |  84 ++++++++----
 .../by-name/wi/windmill/python_executor.patch | 121 ++++--------------
 .../by-name/wi/windmill/python_versions.patch |  37 ++++++
 pkgs/by-name/wi/windmill/update-ui_builder.sh |  33 +++++
 4 files changed, 152 insertions(+), 123 deletions(-)
 create mode 100644 pkgs/by-name/wi/windmill/python_versions.patch
 create mode 100755 pkgs/by-name/wi/windmill/update-ui_builder.sh

diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index ebcc658b9e4a..d24ad1e6fedb 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -16,7 +16,7 @@
   pango,
   pixman,
   pkg-config,
-  python3,
+  python312,
   rustfmt,
   stdenv,
   perl,
@@ -27,6 +27,7 @@
       inherit (callPackage ./fetchers.nix { }) fetchLibrustyV8;
     }
   ),
+  ui_builder ? (callPackage ./ui_builder.nix { }),
   libxml2,
   xmlsec,
   libxslt,
@@ -40,6 +41,7 @@
   cargo,
   coreutils,
   withEnterpriseFeatures ? false,
+  withClosedSourceFeatures ? false,
 }:
 
 let
@@ -66,41 +68,61 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-6htM6p09mPUQmS+QVBDO7Y/tuwweHgA+W/E3XTNunB8=";
 
   buildFeatures = [
-    "embedding"
-    "parquet"
-    "prometheus"
-    "openidconnect"
+    "agent_worker_server"
+    # "benchmark" # DO NOT ACTIVATE, this is for benchmark testing
+    #"bigquery"
     "cloud"
-    "jemalloc"
+    "csharp"
+    "default"
     "deno_core"
-    "license"
+    "dind"
+    #"duckdb"
+    "embedding"
+    "flow_testing"
+    "gcp_trigger"
     "http_trigger"
-    "zip"
-    "oauth2"
+    #"java"
+    "jemalloc"
     "kafka"
-    "otel"
-    "dind"
+    "license"
+    "loki"
+    "mcp"
+    "mqtt_trigger"
+    #"mssql"
+    #"mysql"
+    "nats"
+    #"nu"
+    "oauth2"
+    "openidconnect"
+    #"oracledb"
+    "parquet"
     "php"
-    "mysql"
-    "mssql"
-    "bigquery"
-    "websocket"
+    "postgres_trigger"
     "python"
+    #"ruby"
+    #"rust" # compiler environment is incomplete
+    "scoped_cache"
     "smtp"
-    "csharp"
+    "sqlx"
+    "sqs_trigger"
     "static_frontend"
-    # "rust" # compiler environment is incomplete
+    "websocket"
+    "zip"
   ]
   ++ (lib.optionals withEnterpriseFeatures [
-    "enterprise"
     "enterprise_saml"
-    "tantivy"
+    "enterprise"
+    "otel"
+    "prometheus"
     "stripe"
-  ]);
+    "tantivy"
+  ])
+  ++ (lib.optionals withClosedSourceFeatures [ "private" ]);
 
   patches = [
     ./download.py.config.proto.patch
     ./python_executor.patch
+    ./python_versions.patch
     ./run.ansible.config.proto.patch
     ./run.bash.config.proto.patch
     ./run.bun.config.proto.patch
@@ -111,15 +133,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./run.python3.config.proto.patch
     ./run.rust.config.proto.patch
     ./rust_executor.patch
-    ./swagger-cli.patch
   ];
 
   postPatch = ''
     substituteInPlace windmill-common/src/utils.rs \
       --replace-fail 'unknown-version' 'v${version}'
-
-    substituteInPlace windmill-worker/src/python_executor.rs \
-      --replace-fail 'unknown_system_python_version' '${python3.version}'
   '';
 
   buildInputs = [
@@ -142,19 +160,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # needs a postgres database running
   doCheck = false;
 
-  # TODO; Check if the rpath is still required
-  # patchelf --set-rpath ${lib.makeLibraryPath [ openssl ]} $out/bin/windmill
   postFixup = ''
     wrapProgram "$out/bin/windmill" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]} \
       --prefix PATH : ${
         lib.makeBinPath [
-          python3 # uv searches PATH for system python
+          # uv searches for python on path as well!
+          python312
+
           procps # bash_executor
           coreutils # bash_executor
         ]
       } \
-      --set PYTHON_PATH "${python3}/bin/python3" \
+      --set PYTHON_PATH "${python312}/bin/python3" \
       --set GO_PATH "${go}/bin/go" \
       --set DENO_PATH "${deno}/bin/deno" \
       --set NSJAIL_PATH "${nsjail}/bin/nsjail" \
@@ -186,6 +204,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       cp ${src}/openflow.openapi.yaml .
     '';
 
+    # WORKS
+    npmFlags = [
+      # Skip "postinstall" script that attempts to download and unpack ui-builder (patching out the url with nix-store path doesn't work)
+      "--ignore-scripts"
+    ];
+
     preBuild = ''
       npm run generate-backend-client
     '';
@@ -202,6 +226,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installPhase = ''
       mkdir -p $out/share
       mv build $out/share/windmill-frontend
+
+      mkdir -p $out/share/windmill-frontend/static
+      ln -s ${ui_builder} $out/share/windmill-frontend/static/ui_builder
     '';
   };
 
@@ -213,6 +240,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ];
     })
     (./update-librusty.sh)
+    (./update-ui_builder.sh)
   ];
 
   meta = {
diff --git a/pkgs/by-name/wi/windmill/python_executor.patch b/pkgs/by-name/wi/windmill/python_executor.patch
index 14a1f502e725..8e45cefe0699 100644
--- a/pkgs/by-name/wi/windmill/python_executor.patch
+++ b/pkgs/by-name/wi/windmill/python_executor.patch
@@ -1,100 +1,31 @@
 diff --git a/windmill-worker/src/python_executor.rs b/windmill-worker/src/python_executor.rs
-index 1180652d3..7b4ccf6cf 100644
+index eb6a6e7f30..eb29758c0a 100644
 --- a/windmill-worker/src/python_executor.rs
 +++ b/windmill-worker/src/python_executor.rs
-@@ -290,70 +290,8 @@ impl PyVersion {
-         occupancy_metrics: &mut Option<&mut OccupancyMetrics>,
-     ) -> error::Result<()> {
-         let v = self.to_string_with_dot();
--        append_logs(job_id, w_id, format!("\nINSTALLING PYTHON ({})", v), db).await;
--        // Create dirs for newly installed python
--        // If we dont do this, NSJAIL will not be able to mount cache
--        // For the default version directory created during startup (main.rs)
--        DirBuilder::new()
--            .recursive(true)
--            .create(self.to_cache_dir())
--            .await
--            .expect("could not create initial worker dir");
--
--        let logs = String::new();
--
--        #[cfg(windows)]
--        let uv_cmd = "uv";
--
--        #[cfg(unix)]
--        let uv_cmd = UV_PATH.as_str();
--
--        let mut child_cmd = Command::new(uv_cmd);
--        child_cmd
--            .env_clear()
--            .env("HOME", HOME_ENV.to_string())
--            .env("PATH", PATH_ENV.to_string())
--            .envs(PROXY_ENVS.clone())
--            .args(["python", "install", v, "--python-preference=only-managed"])
--            // TODO: Do we need these?
--            .envs([("UV_PYTHON_INSTALL_DIR", PY_INSTALL_DIR)])
--            .stdout(Stdio::piped())
--            .stderr(Stdio::piped());
--
--        #[cfg(windows)]
--        {
--            child_cmd
--                .env("SystemRoot", SYSTEM_ROOT.as_str())
--                .env("USERPROFILE", crate::USERPROFILE_ENV.as_str())
--                .env(
--                    "TMP",
--                    std::env::var("TMP").unwrap_or_else(|_| String::from("/tmp")),
--                )
--                .env(
--                    "LOCALAPPDATA",
--                    std::env::var("LOCALAPPDATA")
--                        .unwrap_or_else(|_| format!("{}\\AppData\\Local", HOME_ENV.as_str())),
--                );
--        }
--
--        let child_process = start_child_process(child_cmd, "uv").await?;
--
--        append_logs(&job_id, &w_id, logs, db).await;
--        handle_child(
--            job_id,
--            db,
--            mem_peak,
--            &mut None,
--            child_process,
--            false,
--            worker_name,
--            &w_id,
--            "uv",
--            None,
--            false,
--            occupancy_metrics,
--        )
--        .await
-+        append_logs(job_id, w_id, format!("\nREQUESTED PYTHON INSTALL IGNORED ({})", v), db).await;
-+        Err(error::Error::BadConfig(format!("Python is managed through the NixOS system configuration. Change the Windmill instance setting to version 'unknown_system_python_version'")))
-     }
-     async fn find_python(self) -> error::Result<Option<String>> {
-         #[cfg(windows)]
-@@ -391,11 +329,11 @@ impl PyVersion {
-                 "find",
-                 self.to_string_with_dot(),
-                 "--system",
--                "--python-preference=only-managed",
-+                "--python-preference=only-system",
-             ])
-             .envs([
-                 ("UV_PYTHON_INSTALL_DIR", PY_INSTALL_DIR),
--                ("UV_PYTHON_PREFERENCE", "only-managed"),
-+                ("UV_PYTHON_PREFERENCE", "only-system"),
-             ])
-             // .stdout(Stdio::piped())
-             .stderr(Stdio::piped())
-@@ -561,7 +499,7 @@ pub async fn uv_pip_compile(
-             "-p",
-             &py_version.to_string_with_dot(),
-             "--python-preference",
--            "only-managed",
-+            "only-system",
-         ]);
+@@ -273,7 +273,7 @@ pub async fn uv_pip_compile(
+             UV_CACHE_DIR,
+         ];
+ 
+-        args.extend(["-p", &py_version_str, "--python-preference", "only-managed"]);
++        args.extend(["-p", &py_version_str, "--python-preference", "only-system"]);
  
          if no_cache {
+             args.extend(["--no-cache"]);
+@@ -1332,7 +1332,7 @@ async fn spawn_uv_install(
+         let _owner;
+         if let Some(py_path) = py_path.as_ref() {
+             _owner = format!(
+-                "-p {} --python-preference only-managed",
++                "-p {} --python-preference only-system",
+                 py_path.as_str() //
+             );
+             vars.push(("PY_PATH", &_owner));
+@@ -1399,7 +1399,7 @@ async fn spawn_uv_install(
+                 "-p",
+                 py_path.as_str(),
+                 "--python-preference",
+-                "only-managed", //
++                "only-system", //
+             ]);
+         } else {
+             command_args.extend([
diff --git a/pkgs/by-name/wi/windmill/python_versions.patch b/pkgs/by-name/wi/windmill/python_versions.patch
new file mode 100644
index 000000000000..aad77e5c1681
--- /dev/null
+++ b/pkgs/by-name/wi/windmill/python_versions.patch
@@ -0,0 +1,37 @@
+diff --git a/windmill-worker/src/python_versions.rs b/windmill-worker/src/python_versions.rs
+index 3d71e9f9ec..c9166b52c6 100644
+--- a/windmill-worker/src/python_versions.rs
++++ b/windmill-worker/src/python_versions.rs
+@@ -326,6 +326,7 @@ impl PyV {
+     }
+ 
+     pub async fn list_available_python_versions() -> Vec<Self> {
++        return vec![PyVAlias::Py312.into()];
+         match Self::list_available_python_versions_inner().await {
+             Ok(pyvs) => pyvs,
+             Err(e) => {
+@@ -591,6 +592,10 @@ impl PyV {
+         w_id: &str,
+         occupancy_metrics: &mut Option<&mut OccupancyMetrics>,
+     ) -> error::Result<()> {
++        let v = self.to_string();
++        append_logs(job_id, w_id, format!("\nREQUESTED PYTHON INSTALL IGNORED ({})", v), conn).await;
++        return Err(error::Error::BadConfig(format!("Python is managed through the NixOS system configuration. Change the Windmill instance setting to version '3.12'")));
++
+         let v = self.to_string();
+         append_logs(job_id, w_id, format!("\nINSTALLING PYTHON ({})", v), conn).await;
+         // Create dirs for newly installed python
+@@ -695,11 +700,11 @@ impl PyV {
+                 "find",
+                 &self.to_string(),
+                 "--system",
+-                "--python-preference=only-managed",
++                "--python-preference=only-system",
+             ])
+             .envs([
+                 ("UV_PYTHON_INSTALL_DIR", PY_INSTALL_DIR),
+-                ("UV_PYTHON_PREFERENCE", "only-managed"),
++                ("UV_PYTHON_PREFERENCE", "only-system"),
+             ])
+             // .stdout(Stdio::piped())
+             .stderr(Stdio::piped())
diff --git a/pkgs/by-name/wi/windmill/update-ui_builder.sh b/pkgs/by-name/wi/windmill/update-ui_builder.sh
new file mode 100755
index 000000000000..5a023d4ca7b5
--- /dev/null
+++ b/pkgs/by-name/wi/windmill/update-ui_builder.sh
@@ -0,0 +1,33 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p gnugrep gnused nix jq
+# shellcheck shell=bash
+
+set -eu -o pipefail
+
+echo "Windmill UI builder: UPDATING"
+
+# ASSUMES; The UI builder package is referenced in post-install script "untar_ui_builder.js"
+# REF; https://github.com/windmill-labs/windmill/blob/205618af0a60b6bf5fcdd80f2b23c3b490ddbc00/frontend/scripts/untar_ui_builder.js#L23
+
+WINDMILL_LATEST_VERSION=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://api.github.com/repos/windmill-labs/windmill/releases/latest" | jq --raw-output .tag_name)
+UI_BUILDER_SCRIPT=$(curl ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --silent --fail --location "https://github.com/windmill-labs/windmill/raw/$WINDMILL_LATEST_VERSION/frontend/scripts/untar_ui_builder.js")
+
+PACKAGE_DIR=$(dirname "$(readlink --canonicalize-existing "${BASH_SOURCE[0]}")")
+OUTPUT_FILE="$PACKAGE_DIR/ui_builder.nix"
+NEW_URL=$(echo "$UI_BUILDER_SCRIPT" | sed --quiet --regexp-extended "s/.*tarUrl\s*=\s*'([^']+)['].*/\1/p")
+
+TEMP_FILE="$OUTPUT_FILE.tmp"
+cat > "$TEMP_FILE" <<EOF
+# auto-generated file -- DO NOT EDIT!
+{ fetchzip }:
+
+fetchzip {
+  url = "$NEW_URL";
+  sha256 = "$(nix-prefetch-url --type sha256 --unpack "$NEW_URL")";
+  stripRoot = false;
+}
+EOF
+
+mv "$TEMP_FILE" "$OUTPUT_FILE"
+
+echo "Windmill UI builder: UPDATE DONE"
