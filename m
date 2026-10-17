From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windmill: 1.601.1 -> 1.839.0
Date: Sat, 17 Oct 2026 19:11:11 +0000
Message-ID: <575365.patch.02b0a9c7c1b5@nixpkgs.nixlore.dev>
In-Reply-To: <575365@nixpkgs.nixlore.dev>
References: <575365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575365/commits/02b0a9c7c1b57064e4beab0f629eab7d79bbc84b
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/windmill-labs/windmill/blob/v1.839.0/CHANGELOG.md

Releases before 1.783.0 have CVE-2026-29059.

- Regenerate the patches for the new source.
- Remove `rust_executor.patch`. Upstream now has a default value when
  `HOME` is not set.
- Remove the `loki` feature, because upstream removed it.
- Use the `simdutf` archive of `librusty_v8`, because the `deno` crates
  enable the `simdutf` feature of `v8`. Update `update-librusty.sh` to
  get this archive.
- Remove the `mold` linker flag of upstream, because `mold` is not in
  the build environment.
- Set `auditable = false`, because `cargo-auditable` gives the features
  of `windmill` to all workspace members, and `windmill-mcp` refuses
  `oauth2`.
- Set `OPENSSL_NO_VENDOR`, so that the binary links to the `openssl` of
  nixpkgs and does not contain its own copy of OpenSSL.
- Use response files in the cc and ld wrappers, because the link of
  the `windmill` binary has too many arguments for one `exec`.

Assisted-by: Claude:claude-opus-5-5
---
 .../windmill/download.py.config.proto.patch   | 16 ++++-----
 pkgs/by-name/wi/windmill/fetchers.nix         |  4 ++-
 pkgs/by-name/wi/windmill/librusty_v8.nix      |  6 ++--
 pkgs/by-name/wi/windmill/package.nix          | 25 ++++++++++----
 .../by-name/wi/windmill/python_executor.patch | 14 ++++----
 .../by-name/wi/windmill/python_versions.patch | 19 +++++------
 .../windmill/run.ansible.config.proto.patch   | 23 +++++--------
 .../wi/windmill/run.bash.config.proto.patch   | 34 +++++++++----------
 .../wi/windmill/run.bun.config.proto.patch    | 18 +++++-----
 .../wi/windmill/run.csharp.config.proto.patch | 18 +++++-----
 .../wi/windmill/run.go.config.proto.patch     | 20 +++++------
 .../wi/windmill/run.php.config.proto.patch    | 18 +++++-----
 .../run.powershell.config.proto.patch         | 18 +++++-----
 .../windmill/run.python3.config.proto.patch   | 16 ++++-----
 .../wi/windmill/run.rust.config.proto.patch   | 20 +++++------
 pkgs/by-name/wi/windmill/rust_executor.patch  | 13 -------
 pkgs/by-name/wi/windmill/ui_builder.nix       |  4 +--
 pkgs/by-name/wi/windmill/update-librusty.sh   |  4 +--
 18 files changed, 142 insertions(+), 148 deletions(-)
 delete mode 100644 pkgs/by-name/wi/windmill/rust_executor.patch

diff --git a/pkgs/by-name/wi/windmill/download.py.config.proto.patch b/pkgs/by-name/wi/windmill/download.py.config.proto.patch
index 435d7313d10d..dccfb261f4dc 100644
--- a/pkgs/by-name/wi/windmill/download.py.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/download.py.config.proto.patch
@@ -1,37 +1,37 @@
 diff --git a/windmill-worker/nsjail/download.py.config.proto b/windmill-worker/nsjail/download.py.config.proto
-index 5c2989417..7896bde7a 100644
+index 18957bb..84c20be 100644
 --- a/windmill-worker/nsjail/download.py.config.proto
 +++ b/windmill-worker/nsjail/download.py.config.proto
-@@ -22,17 +22,24 @@ keep_caps: true
+@@ -34,17 +34,24 @@ keep_caps: true
  keep_env: true
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
 +	is_bind: true
 +}
- 
+
  mount {
      src: "/bin"
      dst: "/bin"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
-@@ -46,6 +53,7 @@ mount {
+@@ -58,6 +65,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/fetchers.nix b/pkgs/by-name/wi/windmill/fetchers.nix
index 41b800a6e63c..f3b4f900d423 100644
--- a/pkgs/by-name/wi/windmill/fetchers.nix
+++ b/pkgs/by-name/wi/windmill/fetchers.nix
@@ -10,7 +10,9 @@
     args:
     fetchurl {
       name = "librusty_v8-${args.version}";
-      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
+      # The `deno` crates enable the `simdutf` feature of `v8`. That feature
+      # needs the archive that has `simdutf`.
+      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
       sha256 = args.shas.${stdenv.hostPlatform.system};
       meta = {
         inherit (args) version;
diff --git a/pkgs/by-name/wi/windmill/librusty_v8.nix b/pkgs/by-name/wi/windmill/librusty_v8.nix
index 73adf176cf99..40e3c0425241 100644
--- a/pkgs/by-name/wi/windmill/librusty_v8.nix
+++ b/pkgs/by-name/wi/windmill/librusty_v8.nix
@@ -2,10 +2,10 @@
 { fetchLibrustyV8 }:
 
 fetchLibrustyV8 {
-  version = "130.0.7";
+  version = "150.4.0";
   shas = {
     # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "0pdp6h7vbjvq5l9lh25qilmp6xrxg7mj8m263h44f0lv9swnqix6";
-    aarch64-linux = "0nli54vqcrfh9nkz7ma7230k0xmhcrk0jmfbyxcp3rxybarygvxy";
+    x86_64-linux = "0xml6268gjs2pj7xf50gx3ly337c63j5l724b9hgrwfi235651zl";
+    aarch64-linux = "09x5ck4fh3i90dfx1apambmmif0pwm18p19jdxwsb5m32lw2i7jk";
   };
 }
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 1b23cef58f6a..9be34416db63 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -47,13 +47,13 @@
 
 let
   pname = "windmill";
-  version = "1.601.1";
+  version = "1.839.0";
 
   src = fetchFromGitHub {
     owner = "windmill-labs";
     repo = "windmill";
     rev = "v${version}";
-    hash = "sha256-3Djrk8gHW3NjNzSy4A38LmTfl18LKDKgFeNMBPKlhfM=";
+    hash = "sha256-YiaC5jAa3UechdnHtHtDh9Aekl/bJ+dzvMrL46JDTjY=";
   };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -64,9 +64,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
     SQLX_OFFLINE = "true";
     FRONTEND_BUILD_DIR = "${finalAttrs.passthru.web-ui}/share/windmill-frontend";
     RUSTY_V8_ARCHIVE = librusty_v8;
+    # `rdkafka` enables the `vendored` feature of `openssl-sys`. Link to the
+    # `openssl` of nixpkgs and not to a copy of OpenSSL inside the binary.
+    OPENSSL_NO_VENDOR = 1;
+    # The link of the `windmill` binary has too many arguments for one `exec`:
+    # /nix/store/[...]/bin/cc: line 283: /nix/store/[...]/bin/gcc: Argument list too long
+    NIX_CC_USE_RESPONSE_FILE = 1;
+    NIX_LD_USE_RESPONSE_FILE = 1;
   };
 
-  cargoHash = "sha256-ivfseD1zWcy4P8Anbo/e1r2rRma/6mj25blkrXpwNHE=";
+  cargoHash = "sha256-nvHxM/oqHC+2Ub0T9zgoHp3vT+8oomPvoLveRNgMMg4=";
 
   buildFeatures = [
     "agent_worker_server"
@@ -86,7 +93,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "jemalloc"
     "kafka"
     "license"
-    "loki"
     "mcp"
     "mqtt_trigger"
     #"mssql"
@@ -133,12 +139,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./run.powershell.config.proto.patch
     ./run.python3.config.proto.patch
     ./run.rust.config.proto.patch
-    ./rust_executor.patch
   ];
 
   postPatch = ''
     substituteInPlace windmill-common/src/utils.rs \
       --replace-fail 'unknown-version' 'v${version}'
+
+    # Upstream links with `mold`, which is not in the build environment.
+    substituteInPlace .cargo/config.toml \
+      --replace-fail '"-C", "link-arg=-fuse-ld=mold"' ""
   '';
 
   buildInputs = [
@@ -161,6 +170,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # needs a postgres database running
   doCheck = false;
 
+  # `cargo-auditable` gives the features of `windmill` to `cargo metadata` for
+  # all workspace members, and `windmill-mcp` refuses `oauth2`.
+  auditable = false;
+
   postFixup = ''
     wrapProgram "$out/bin/windmill" \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ stdenv.cc.cc ]} \
@@ -195,7 +208,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     sourceRoot = "${src.name}/frontend";
 
-    npmDepsHash = "sha256-eVN7q8hRH7NYjZiE5dLRMUKlyrtnAPGPdYV6/S4Sc+4=";
+    npmDepsHash = "sha256-PbEplDmyXUSh4JlV5X1kJhN1I5n1OdluYgfXm6KtOfU=";
 
     # without these you get a
     # FATAL ERROR: Ineffective mark-compacts near heap limit Allocation failed - JavaScript heap out of memory
diff --git a/pkgs/by-name/wi/windmill/python_executor.patch b/pkgs/by-name/wi/windmill/python_executor.patch
index 8e45cefe0699..b226ac0b616d 100644
--- a/pkgs/by-name/wi/windmill/python_executor.patch
+++ b/pkgs/by-name/wi/windmill/python_executor.patch
@@ -1,17 +1,17 @@
 diff --git a/windmill-worker/src/python_executor.rs b/windmill-worker/src/python_executor.rs
-index eb6a6e7f30..eb29758c0a 100644
+index e7ddd91..cbc66af 100644
 --- a/windmill-worker/src/python_executor.rs
 +++ b/windmill-worker/src/python_executor.rs
-@@ -273,7 +273,7 @@ pub async fn uv_pip_compile(
-             UV_CACHE_DIR,
+@@ -344,7 +344,7 @@ pub async fn uv_pip_compile(
+             &*UV_CACHE_DIR,
          ];
- 
+
 -        args.extend(["-p", &py_version_str, "--python-preference", "only-managed"]);
 +        args.extend(["-p", &py_version_str, "--python-preference", "only-system"]);
- 
+
          if no_cache {
              args.extend(["--no-cache"]);
-@@ -1332,7 +1332,7 @@ async fn spawn_uv_install(
+@@ -2299,7 +2299,7 @@ async fn spawn_uv_install(
          let _owner;
          if let Some(py_path) = py_path.as_ref() {
              _owner = format!(
@@ -20,7 +20,7 @@ index eb6a6e7f30..eb29758c0a 100644
                  py_path.as_str() //
              );
              vars.push(("PY_PATH", &_owner));
-@@ -1399,7 +1399,7 @@ async fn spawn_uv_install(
+@@ -2377,7 +2377,7 @@ async fn spawn_uv_install(
                  "-p",
                  py_path.as_str(),
                  "--python-preference",
diff --git a/pkgs/by-name/wi/windmill/python_versions.patch b/pkgs/by-name/wi/windmill/python_versions.patch
index aad77e5c1681..54003a714ab7 100644
--- a/pkgs/by-name/wi/windmill/python_versions.patch
+++ b/pkgs/by-name/wi/windmill/python_versions.patch
@@ -1,16 +1,16 @@
 diff --git a/windmill-worker/src/python_versions.rs b/windmill-worker/src/python_versions.rs
-index 3d71e9f9ec..c9166b52c6 100644
+index 3a15de1..eeb4dc5 100644
 --- a/windmill-worker/src/python_versions.rs
 +++ b/windmill-worker/src/python_versions.rs
-@@ -326,6 +326,7 @@ impl PyV {
+@@ -300,6 +300,7 @@ impl PyV {
      }
- 
+
      pub async fn list_available_python_versions() -> Vec<Self> {
 +        return vec![PyVAlias::Py312.into()];
          match Self::list_available_python_versions_inner().await {
              Ok(pyvs) => pyvs,
              Err(e) => {
-@@ -591,6 +592,10 @@ impl PyV {
+@@ -526,6 +527,10 @@ impl PyV {
          w_id: &str,
          occupancy_metrics: &mut Option<&mut OccupancyMetrics>,
      ) -> error::Result<()> {
@@ -21,17 +21,16 @@ index 3d71e9f9ec..c9166b52c6 100644
          let v = self.to_string();
          append_logs(job_id, w_id, format!("\nINSTALLING PYTHON ({})", v), conn).await;
          // Create dirs for newly installed python
-@@ -695,11 +700,11 @@ impl PyV {
+@@ -695,10 +700,10 @@ impl PyV {
                  "find",
                  &self.to_string(),
                  "--system",
 -                "--python-preference=only-managed",
 +                "--python-preference=only-system",
              ])
-             .envs([
-                 ("UV_PYTHON_INSTALL_DIR", PY_INSTALL_DIR),
--                ("UV_PYTHON_PREFERENCE", "only-managed"),
-+                ("UV_PYTHON_PREFERENCE", "only-system"),
-             ])
+             .env("UV_PYTHON_INSTALL_DIR", &*PY_INSTALL_DIR)
+-            .env("UV_PYTHON_PREFERENCE", "only-managed")
++            .env("UV_PYTHON_PREFERENCE", "only-system")
+             .env("UV_CACHE_DIR", &*UV_CACHE_DIR)
              // .stdout(Stdio::piped())
              .stderr(Stdio::piped())
diff --git a/pkgs/by-name/wi/windmill/run.ansible.config.proto.patch b/pkgs/by-name/wi/windmill/run.ansible.config.proto.patch
index 39800486d8f8..b9eebabd1958 100644
--- a/pkgs/by-name/wi/windmill/run.ansible.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.ansible.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.ansible.config.proto b/windmill-worker/nsjail/run.ansible.config.proto
-index 65a8ea700..d4c8c2afc 100644
+index ce5dab1..580f3df 100644
 --- a/windmill-worker/nsjail/run.ansible.config.proto
 +++ b/windmill-worker/nsjail/run.ansible.config.proto
-@@ -18,16 +18,24 @@ keep_caps: false
+@@ -20,16 +20,24 @@ keep_caps: false
  keep_env: true
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,27 +18,20 @@ index 65a8ea700..d4c8c2afc 100644
      is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
      is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -42,12 +50,14 @@ mount {
-     src: "/root/.local/share/uv/tools/ansible"
-     dst: "/root/.local/share/uv/tools/ansible"
-     is_bind: true
-+    mandatory: false
- }
- 
- mount {
+
+
+@@ -51,6 +59,7 @@ mount {
      src: "/usr"
      dst: "/usr"
      is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.bash.config.proto.patch b/pkgs/by-name/wi/windmill/run.bash.config.proto.patch
index 5b893c407305..2840aee15e6e 100644
--- a/pkgs/by-name/wi/windmill/run.bash.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.bash.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.bash.config.proto b/windmill-worker/nsjail/run.bash.config.proto
-index 63018f765..d8bb0c0a7 100644
+index 899f7ca..655e404 100644
 --- a/windmill-worker/nsjail/run.bash.config.proto
 +++ b/windmill-worker/nsjail/run.bash.config.proto
-@@ -15,10 +15,17 @@ keep_caps: false
+@@ -17,10 +17,17 @@ keep_caps: false
  keep_env: true
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,29 +18,29 @@ index 63018f765..d8bb0c0a7 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
-@@ -32,6 +39,7 @@ mount {
-     src: "/bin"
-     dst: "/bin"
- 	is_bind: true
-+    mandatory: false
- }
- 
- mount {
-@@ -45,6 +53,7 @@ mount {
+@@ -41,6 +48,7 @@ mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -60,6 +69,7 @@ mount {
+
+
+@@ -56,6 +64,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
+@@ -88,6 +97,7 @@ mount {
+     src: "/etc"
+     dst: "/etc"
+ 	is_bind: true
++    mandatory: false
+ }
+
+ # Container runtimes bind exactly these 3 files as separate submounts over
diff --git a/pkgs/by-name/wi/windmill/run.bun.config.proto.patch b/pkgs/by-name/wi/windmill/run.bun.config.proto.patch
index 20367ab458dc..05ca2f601622 100644
--- a/pkgs/by-name/wi/windmill/run.bun.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.bun.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.bun.config.proto b/windmill-worker/nsjail/run.bun.config.proto
-index 527d49cf7..b5e64beec 100644
+index cd1510a..d834d62 100644
 --- a/windmill-worker/nsjail/run.bun.config.proto
 +++ b/windmill-worker/nsjail/run.bun.config.proto
-@@ -17,16 +17,24 @@ clone_newcgroup: false
- keep_caps: false
- keep_env: true
- 
+@@ -24,16 +24,24 @@ keep_env: true
+ # execs nsjail: the loader honours `LD_PRELOAD` before the jail exists.
+ {ENVARS}
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index 527d49cf7..b5e64beec 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
-@@ -47,6 +55,7 @@ mount {
+@@ -54,6 +62,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.csharp.config.proto.patch b/pkgs/by-name/wi/windmill/run.csharp.config.proto.patch
index 954a8bb017b4..7835ed3b3e7f 100644
--- a/pkgs/by-name/wi/windmill/run.csharp.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.csharp.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.csharp.config.proto b/windmill-worker/nsjail/run.csharp.config.proto
-index 389448eff..ee51c1bfb 100644
+index cf2d4f7..85efc92 100644
 --- a/windmill-worker/nsjail/run.csharp.config.proto
 +++ b/windmill-worker/nsjail/run.csharp.config.proto
-@@ -15,16 +15,24 @@ keep_caps: false
- keep_env: true
+@@ -20,16 +20,24 @@ keep_env: true
+ {ENVARS}
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index 389448eff..ee51c1bfb 100644
      is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
      is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -40,6 +48,7 @@ mount {
+
+
+@@ -45,6 +53,7 @@ mount {
      src: "/usr"
      dst: "/usr"
      is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.go.config.proto.patch b/pkgs/by-name/wi/windmill/run.go.config.proto.patch
index 99973f7ec2f3..06b95d7d40d3 100644
--- a/pkgs/by-name/wi/windmill/run.go.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.go.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.go.config.proto b/windmill-worker/nsjail/run.go.config.proto
-index 1ba6f52d5..21614fabb 100644
+index 691707b..4bf766e 100644
 --- a/windmill-worker/nsjail/run.go.config.proto
 +++ b/windmill-worker/nsjail/run.go.config.proto
-@@ -14,16 +14,24 @@ clone_newuser: {CLONE_NEWUSER}
- keep_caps: false
- keep_env: true
- 
+@@ -19,16 +19,24 @@ keep_env: true
+ # execs nsjail: the loader honours `LD_PRELOAD` before the jail exists.
+ {ENVARS}
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index 1ba6f52d5..21614fabb 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -39,6 +47,7 @@ mount {
+
+
+@@ -44,6 +52,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.php.config.proto.patch b/pkgs/by-name/wi/windmill/run.php.config.proto.patch
index bd867b8b7871..df5d86457c7a 100644
--- a/pkgs/by-name/wi/windmill/run.php.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.php.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.php.config.proto b/windmill-worker/nsjail/run.php.config.proto
-index d3752d33b..9e4b19793 100644
+index 3156d6a..28642d3 100644
 --- a/windmill-worker/nsjail/run.php.config.proto
 +++ b/windmill-worker/nsjail/run.php.config.proto
-@@ -15,16 +15,24 @@ keep_caps: false
- keep_env: true
+@@ -20,16 +20,24 @@ keep_env: true
+ {ENVARS}
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index d3752d33b..9e4b19793 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -40,6 +48,7 @@ mount {
+
+
+@@ -45,6 +53,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.powershell.config.proto.patch b/pkgs/by-name/wi/windmill/run.powershell.config.proto.patch
index 68fc124b6544..d9e4b76ea178 100644
--- a/pkgs/by-name/wi/windmill/run.powershell.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.powershell.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.powershell.config.proto b/windmill-worker/nsjail/run.powershell.config.proto
-index 93a48d4fe..97dc236e5 100644
+index 5fd758a..6186d0e 100644
 --- a/windmill-worker/nsjail/run.powershell.config.proto
 +++ b/windmill-worker/nsjail/run.powershell.config.proto
-@@ -15,10 +15,17 @@ keep_caps: false
+@@ -17,10 +17,17 @@ keep_caps: false
  keep_env: true
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,21 +18,21 @@ index 93a48d4fe..97dc236e5 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
-@@ -38,6 +45,7 @@ mount {
+@@ -40,6 +47,7 @@ mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -53,6 +61,7 @@ mount {
+
+
+@@ -55,6 +63,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.python3.config.proto.patch b/pkgs/by-name/wi/windmill/run.python3.config.proto.patch
index 454250875230..93687507293f 100644
--- a/pkgs/by-name/wi/windmill/run.python3.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.python3.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.python3.config.proto b/windmill-worker/nsjail/run.python3.config.proto
-index b49b9cfbf..35241bbd0 100644
+index 269ae1f..aa6f31a 100644
 --- a/windmill-worker/nsjail/run.python3.config.proto
 +++ b/windmill-worker/nsjail/run.python3.config.proto
-@@ -18,16 +18,24 @@ keep_caps: false
+@@ -20,16 +20,24 @@ keep_caps: false
  keep_env: true
  mount_proc: true
- 
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index b49b9cfbf..35241bbd0 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -43,6 +51,7 @@ mount {
+
+
+@@ -45,6 +53,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/run.rust.config.proto.patch b/pkgs/by-name/wi/windmill/run.rust.config.proto.patch
index b5d4924ef083..7d9bc29950b1 100644
--- a/pkgs/by-name/wi/windmill/run.rust.config.proto.patch
+++ b/pkgs/by-name/wi/windmill/run.rust.config.proto.patch
@@ -1,11 +1,11 @@
 diff --git a/windmill-worker/nsjail/run.rust.config.proto b/windmill-worker/nsjail/run.rust.config.proto
-index 3357cd88a..c0a1e9534 100644
+index 2b60847..aef80f5 100644
 --- a/windmill-worker/nsjail/run.rust.config.proto
 +++ b/windmill-worker/nsjail/run.rust.config.proto
-@@ -14,16 +14,24 @@ clone_newuser: {CLONE_NEWUSER}
- keep_caps: false
- keep_env: true
- 
+@@ -19,16 +19,24 @@ keep_env: true
+ # execs nsjail: the loader honours `LD_PRELOAD` before the jail exists.
+ {ENVARS}
+
 +mount {
 +    src: "/nix/store"
 +    dst: "/nix/store"
@@ -18,20 +18,20 @@ index 3357cd88a..c0a1e9534 100644
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
      src: "/lib"
      dst: "/lib"
  	is_bind: true
 +    mandatory: false
  }
- 
- 
-@@ -39,6 +47,7 @@ mount {
+
+
+@@ -44,6 +52,7 @@ mount {
      src: "/usr"
      dst: "/usr"
  	is_bind: true
 +    mandatory: false
  }
- 
+
  mount {
diff --git a/pkgs/by-name/wi/windmill/rust_executor.patch b/pkgs/by-name/wi/windmill/rust_executor.patch
deleted file mode 100644
index 7fdd2fe8f1d0..000000000000
--- a/pkgs/by-name/wi/windmill/rust_executor.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/windmill-worker/src/rust_executor.rs b/windmill-worker/src/rust_executor.rs
-index 95fd82210..ed7b298e1 100644
---- a/windmill-worker/src/rust_executor.rs
-+++ b/windmill-worker/src/rust_executor.rs
-@@ -29,7 +29,7 @@ use crate::SYSTEM_ROOT;
- const NSJAIL_CONFIG_RUN_RUST_CONTENT: &str = include_str!("../nsjail/run.rust.config.proto");
- 
- lazy_static::lazy_static! {
--    static ref HOME_DIR: String = std::env::var("HOME").expect("Could not find the HOME environment variable");
-+    static ref HOME_DIR: String = std::env::var("HOME").unwrap_or_else(|_| format!("{}/cargo", windmill_common::worker::ROOT_CACHE_DIR));
-     static ref CARGO_HOME: String = std::env::var("CARGO_HOME").unwrap_or_else(|_| { CARGO_HOME_DEFAULT.clone() });
-     static ref RUSTUP_HOME: String = std::env::var("RUSTUP_HOME").unwrap_or_else(|_| { RUSTUP_HOME_DEFAULT.clone() });
-     static ref CARGO_PATH: String = std::env::var("CARGO_PATH").unwrap_or_else(|_| format!("{}/bin/cargo", CARGO_HOME.as_str()));
diff --git a/pkgs/by-name/wi/windmill/ui_builder.nix b/pkgs/by-name/wi/windmill/ui_builder.nix
index 2f46d263497b..8b5daa3b2e5a 100644
--- a/pkgs/by-name/wi/windmill/ui_builder.nix
+++ b/pkgs/by-name/wi/windmill/ui_builder.nix
@@ -2,7 +2,7 @@
 { fetchzip }:
 
 fetchzip {
-  url = "https://pub-06154ed168a24e73a86ab84db6bf15d8.r2.dev/ui_builder-7a79f03.tar.gz";
-  sha256 = "1r5dkymjlqngwvpiv11pr0sdhkw0wp4jg0rhrwzczl3jjnc2azwq";
+  url = "https://pub-06154ed168a24e73a86ab84db6bf15d8.r2.dev/ui_builder-6880a7f.tar.gz";
+  sha256 = "1gyr4f48k67xyjhi2gvll2rwmbfzp862c86gkf4sv165fyq9pcix";
   stripRoot = false;
 }
diff --git a/pkgs/by-name/wi/windmill/update-librusty.sh b/pkgs/by-name/wi/windmill/update-librusty.sh
index 0470804bccbf..54e4e1b0bf19 100755
--- a/pkgs/by-name/wi/windmill/update-librusty.sh
+++ b/pkgs/by-name/wi/windmill/update-librusty.sh
@@ -34,8 +34,8 @@ fetchLibrustyV8 {
   version = "$NEW_VERSION";
   shas = {
     # NOTE; Follows supported platforms of package (see meta.platforms attribute)!
-    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_x86_64-unknown-linux-gnu.a.gz)";
-    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_release_aarch64-unknown-linux-gnu.a.gz)";
+    x86_64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_simdutf_release_x86_64-unknown-linux-gnu.a.gz)";
+    aarch64-linux = "$(nix-prefetch-url --type sha256 https://github.com/denoland/rusty_v8/releases/download/v"$NEW_VERSION"/librusty_v8_simdutf_release_aarch64-unknown-linux-gnu.a.gz)";
   };
 }
 EOF
