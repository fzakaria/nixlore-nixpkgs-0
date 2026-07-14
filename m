From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] stremio-linux-shell: 1.0.2 -> 1.1.1
Date: Tue, 14 Jul 2026 00:04:51 +0000
Message-ID: <541635.patch.f2d9d941741d@nixpkgs.nixlore.dev>
In-Reply-To: <541635@nixpkgs.nixlore.dev>
References: <541635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541635/commits/f2d9d941741d88481a97bf9cbbb6ea958c53a5f0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:

- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.0.3
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.1.0
- https://github.com/Stremio/stremio-linux-shell/releases/tag/v1.1.1

Diff: https://github.com/Stremio/stremio-linux-shell/compare/v1.0.2...v1.1.1
(cherry picked from commit 4bc82db07926f2d4eabb965461409f9208dc6c5f)
---
 .../st/stremio-linux-shell/out-path.patch     | 33 +++++++++++++++++++
 .../st/stremio-linux-shell/package.nix        | 17 +++++-----
 2 files changed, 42 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/by-name/st/stremio-linux-shell/out-path.patch

diff --git a/pkgs/by-name/st/stremio-linux-shell/out-path.patch b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
new file mode 100644
index 000000000000..537098321f45
--- /dev/null
+++ b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
@@ -0,0 +1,33 @@
+diff --git a/build.rs b/build.rs
+index aa2bec5..f37a94d 100644
+--- a/build.rs
++++ b/build.rs
+@@ -46,7 +46,7 @@ fn setup_po() -> Result<()> {
+ fn setup_schemas(filename: &str) -> Result<()> {
+     println!("cargo:rerun-if-changed={DATA_DIR}");
+ 
+-    let out_dir = dirs::data_dir().expect("Failed to get data dir");
++    let out_dir = std::path::PathBuf::from("@out@/share");
+     let out_dir = out_dir.join("glib-2.0/schemas");
+ 
+     fs::create_dir_all(&out_dir)?;
+diff --git a/data/com.stremio.Stremio.service b/data/com.stremio.Stremio.service
+index 7cfb139..7491969 100644
+--- a/data/com.stremio.Stremio.service
++++ b/data/com.stremio.Stremio.service
+@@ -1,3 +1,3 @@
+ [D-BUS Service]
+ Name=com.stremio.Stremio
+-Exec=/app/bin/stremio --gapplication-service
++Exec=@out@/bin/stremio --gapplication-service
+diff --git a/data/stremio.sh b/data/stremio.sh
+index 161bada..37373b0 100644
+--- a/data/stremio.sh
++++ b/data/stremio.sh
+@@ -5,4 +5,4 @@ if ls /dev/nvidia0 &>/dev/null 2>&1; then
+     export GSK_RENDERER=opengl
+ fi
+ 
+-exec /app/libexec/stremio/stremio "$@"
+\ No newline at end of file
++exec @out@/libexec/stremio/stremio "$@"
diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 6cafbeee84d2..37de914a75a8 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -26,7 +26,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stremio-linux-shell";
-  version = "1.0.2";
+  version = "1.1.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -35,17 +35,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Stremio";
     repo = "stremio-linux-shell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NbzUAv/L8xzdepqn677nlROumjlliZIHzPXIToHHeTU=";
+    hash = "sha256-L4axAO+Ky0QKC/WiGvpvSAsqld60znknxbSnSDCxPnY=";
   };
 
-  cargoHash = "sha256-yafkD7D0E+lbFV7MlLwQM4iWC8Glo/Tn2F+TFff6GoM=";
+  cargoHash = "sha256-fI3HplELOl0EG8JIZYnPi9Nm0K1F7eA13gIsP3AKTjQ=";
 
-  postPatch = ''
-    substituteInPlace data/com.stremio.Stremio.service \
-      --replace-fail "Exec=/app/bin/stremio" "Exec=$out/bin/stremio"
+  patches = [
+    ./out-path.patch
+  ];
 
-    substituteInPlace data/stremio.sh \
-      --replace-fail "/app/libexec/stremio/stremio" "$out/libexec/stremio/stremio"
+  postPatch = ''
+    substituteInPlace data/com.stremio.Stremio.service data/stremio.sh build.rs \
+      --subst-var out
   '';
 
   nativeBuildInputs = [
