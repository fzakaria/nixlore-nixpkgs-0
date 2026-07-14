From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] stremio-linux-shell: install more files to match upstream packaging
Date: Tue, 14 Jul 2026 00:04:52 +0000
Message-ID: <541635.patch.985cd6a3bab5@nixpkgs.nixlore.dev>
In-Reply-To: <541635@nixpkgs.nixlore.dev>
References: <541635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541635/commits/985cd6a3bab557f17579deec5356ef06e3a24272
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Stremio/stremio-linux-shell/blob/v1.1.1/flatpak/com.stremio.Stremio.Devel.json
(cherry picked from commit 6effa7d92700d98234307f571c3cde2b8e632b2a)
---
 pkgs/by-name/st/stremio-linux-shell/out-path.patch | 13 +++++++++++--
 pkgs/by-name/st/stremio-linux-shell/package.nix    |  2 ++
 2 files changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stremio-linux-shell/out-path.patch b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
index 537098321f45..db60b233ce0b 100644
--- a/pkgs/by-name/st/stremio-linux-shell/out-path.patch
+++ b/pkgs/by-name/st/stremio-linux-shell/out-path.patch
@@ -1,13 +1,22 @@
 diff --git a/build.rs b/build.rs
-index aa2bec5..f37a94d 100644
+index aa2bec5..d512a42 100644
 --- a/build.rs
 +++ b/build.rs
+@@ -26,7 +26,7 @@ fn setup_po() -> Result<()> {
+             && extension == "po"
+             && let Some(po_lang) = path.file_stem()
+         {
+-            let mo_dir = po_dir.join(po_lang).join("LC_MESSAGES");
++            let mo_dir = Path::new("@out@/share/locale").join(po_lang).join("LC_MESSAGES");
+ 
+             fs::create_dir_all(&mo_dir)?;
+ 
 @@ -46,7 +46,7 @@ fn setup_po() -> Result<()> {
  fn setup_schemas(filename: &str) -> Result<()> {
      println!("cargo:rerun-if-changed={DATA_DIR}");
  
 -    let out_dir = dirs::data_dir().expect("Failed to get data dir");
-+    let out_dir = std::path::PathBuf::from("@out@/share");
++    let out_dir = Path::new("@out@/share");
      let out_dir = out_dir.join("glib-2.0/schemas");
  
      fs::create_dir_all(&out_dir)?;
diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
index 37de914a75a8..a2cf7b934ba5 100644
--- a/pkgs/by-name/st/stremio-linux-shell/package.nix
+++ b/pkgs/by-name/st/stremio-linux-shell/package.nix
@@ -68,9 +68,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     install -Dm644 data/icons/com.stremio.Stremio.svg $out/share/icons/hicolor/scalable/apps/com.stremio.Stremio.svg
     install -Dm644 data/com.stremio.Stremio.desktop $out/share/applications/com.stremio.Stremio.desktop
+    install -Dm644 data/com.stremio.Stremio.metainfo.xml $out/share/metainfo/com.stremio.Stremio.metainfo.xml
     install -Dm644 data/com.stremio.Stremio.service $out/share/dbus-1/services/com.stremio.Stremio.service
     install -Dm644 data/server.js $out/libexec/stremio/server.js
     install -Dm755 data/stremio.sh $out/bin/stremio
+    install -Dm644 LICENSE $out/share/licenses/stremio/LICENSE
 
     mv $out/bin/stremio-linux-shell $out/libexec/stremio/stremio
   '';
