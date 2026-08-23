From: "poach3r" <poacherGoneWild@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rsname: init at 1.1.0
Date: Sun, 23 Aug 2026 04:08:34 +0000
Message-ID: <555606.patch.99405700129c@nixpkgs.nixlore.dev>
In-Reply-To: <555606@nixpkgs.nixlore.dev>
References: <555606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555606/commits/99405700129cddb465f968ff9b6fe37b743ed265
X-GitHub-Login: poach3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Qwen3.6-35B
---
 pkgs/by-name/rs/rsname/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/rs/rsname/package.nix

diff --git a/pkgs/by-name/rs/rsname/package.nix b/pkgs/by-name/rs/rsname/package.nix
new file mode 100644
index 000000000000..bbcd6f4d8160
--- /dev/null
+++ b/pkgs/by-name/rs/rsname/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromCodeberg,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "rsname";
+  version = "1.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "poacher";
+    repo = "rsname";
+    rev = "611c610ef8bf18ede56b772779f6848788b647e4";
+    hash = "sha256-8KJSBZP6H9GL9aQn3IpuY2WKRu/jlBplBGO1Xg2gE/8=";
+  };
+
+  cargoHash = "sha256-ZvzCDwptWye4jQBBAGCn3x8u1/wf5KEj+jmRDVSS0iY=";
+
+  meta = {
+    description = "Rename files on the command line";
+    homepage = "https://codeberg.org/poacher/rsname";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ poacher ];
+    mainProgram = "rn";
+    platforms = lib.platforms.all;
+  };
+})
