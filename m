From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spotix: init at 0-unstable-2025-12-21
Date: Fri, 26 Dec 2025 10:44:21 +0000
Message-ID: <474297.patch.2cca85310d3f@nixpkgs.nixlore.dev>
In-Reply-To: <474297@nixpkgs.nixlore.dev>
References: <474297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474297/commits/2cca85310d3f1f8c6dbdcf00df7ef3c3aaadcdd1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spotix/package.nix | 66 ++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/sp/spotix/package.nix

diff --git a/pkgs/by-name/sp/spotix/package.nix b/pkgs/by-name/sp/spotix/package.nix
new file mode 100644
index 000000000000..e71da39d6cf4
--- /dev/null
+++ b/pkgs/by-name/sp/spotix/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  gitMinimal,
+  pkg-config,
+  alsa-lib,
+  glib,
+  gtk3,
+  pango,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "spotix";
+  version = "0-unstable-2025-12-21";
+
+  src = fetchFromGitHub {
+    owner = "skyline69";
+    repo = "spotix";
+    rev = "c551160b13b14b841d2c636ab14cc71f70e65f07";
+    leaveDotGit = true;
+    hash = "sha256-DY+G9uwpkE4AbhoarYmQ6JQFjeKr/AIddHavnGTxCzs=";
+    # hash = "sha256-uMQm0XF0Myd59xho9HeM954PP53AXdXRQ5HO+LBH35A=";
+  };
+
+  preBuild = ''
+    rm -rf spotix-core/build.rs
+    # mkdir -p $OUT_DIR
+    # echo "https://github.com/skyline69/spotix" > $OUT_DIR/remote-url.txt
+    # echo "" > $OUT_DIR/remote-url.txt
+    # echo "" > $OUT_DIR/build-time.txt
+    substituteInPlace spotix-core/src/lib.rs \
+      --replace-fail \
+        'pub const BUILD_TIME: &str = include!(concat!(env!("OUT_DIR"), "/build-time.txt"));' \
+        'pub const BUILD_TIME: &str = "";' \
+      --replace-fail \
+        'pub const REMOTE_URL: &str = include!(concat!(env!("OUT_DIR"), "/remote-url.txt"));' \
+        'pub const REMOTE_URL: &str = "https://github.com/skyline69/spotix";'
+  '';
+
+  env = {
+    # OUT_DIR = "${placeholder "out"}";
+  };
+
+  nativeBuildInputs = [
+    gitMinimal
+    pkg-config
+  ];
+
+  buildInputs = [
+    alsa-lib
+    glib
+    gtk3
+    pango
+  ];
+
+  cargoHash = "sha256-4hCFldc3bKJJkYYDUvs6wZ48+jixLJgq1cy81j+SKb4=";
+
+  meta = {
+    description = "Fast, native Spotify client written in Rust";
+    homepage = "https://github.com/skyline69/spotix";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "spotix";
+  };
+})
