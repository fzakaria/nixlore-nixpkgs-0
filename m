From: "ToasterUwU" <Aki@ToasterUwU.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberia: init at 0.2.8
Date: Fri, 21 Aug 2026 19:17:54 +0000
Message-ID: <555171.patch.c66761304925@nixpkgs.nixlore.dev>
In-Reply-To: <555171@nixpkgs.nixlore.dev>
References: <555171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555171/commits/c66761304925eacf83a64f219bc3ea206a883fee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 58e98d739dc1f9a9c6714e96c792525b125464b3)
---
 pkgs/by-name/cy/cyberia/package.nix | 73 +++++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/cy/cyberia/package.nix

diff --git a/pkgs/by-name/cy/cyberia/package.nix b/pkgs/by-name/cy/cyberia/package.nix
new file mode 100644
index 000000000000..4f868d1c670c
--- /dev/null
+++ b/pkgs/by-name/cy/cyberia/package.nix
@@ -0,0 +1,73 @@
+{
+  rustPlatform,
+  fetchFromForgejo,
+  fetchNpmDeps,
+  cargo-tauri,
+  nodejs,
+  npmHooks,
+  pkg-config,
+  lib,
+  stdenv,
+  wrapGAppsHook4,
+  dbus,
+  glib-networking,
+  gtk3,
+  webkitgtk_4_1,
+  alsa-lib,
+  libappindicator,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cyberia";
+  version = "0.2.8";
+
+  __structuredAttrs = true;
+
+  src = fetchFromForgejo {
+    domain = "git.gay";
+    owner = "zutyosh";
+    repo = "Cyberia";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-MKq3Q0g02JiTnwyjUNv1CzCCmG43ZFCffRa7BmUU5SU=";
+  };
+
+  cargoRoot = "src-tauri";
+  buildAndTestSubdir = finalAttrs.cargoRoot;
+  cargoHash = "sha256-ghdZyJt/hE+r/D+FqyLrUNSvVDZf+FRv463K33XrNbs=";
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    inherit (finalAttrs) src;
+    hash = "sha256-aZsQHb1Hj7dmz/04E6KJ5AMKKTcN+4fSK8phwDg2YAU=";
+  };
+
+  nativeBuildInputs = [
+    cargo-tauri.hook
+
+    nodejs
+    npmHooks.npmConfigHook
+
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook4 ];
+
+  buildInputs = [
+    dbus
+    gtk3
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    glib-networking
+    webkitgtk_4_1
+    alsa-lib
+    libappindicator
+  ];
+
+  meta = {
+    description = "VRCX style client for Resonite";
+    homepage = "https://git.gay/zutyosh/Cyberia";
+    changelog = "https://git.gay/zutyosh/Cyberia/releases/tag/v${finalAttrs.version}";
+    mainProgram = "cyberia";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ toasteruwu ];
+  };
+})
