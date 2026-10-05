From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitritter: init at 2026-10
Date: Mon, 05 Oct 2026 11:48:03 +0000
Message-ID: <570483.patch.15a9d4dd082f@nixpkgs.nixlore.dev>
In-Reply-To: <570483@nixpkgs.nixlore.dev>
References: <570483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570483/commits/15a9d4dd082f4e084ddec4877613279acdb92c6b
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitritter/package.nix | 67 +++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/bi/bitritter/package.nix

diff --git a/pkgs/by-name/bi/bitritter/package.nix b/pkgs/by-name/bi/bitritter/package.nix
new file mode 100644
index 000000000000..b76b4806f4a1
--- /dev/null
+++ b/pkgs/by-name/bi/bitritter/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromCodeberg,
+  rustPlatform,
+  pkg-config,
+  wrapGAppsHook4,
+  meson,
+  ninja,
+  rustc,
+  cargo,
+  desktop-file-utils,
+  openssl,
+  libadwaita,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bitritter";
+  version = "2026-10";
+
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "Chfkch";
+    repo = "bitritter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-V3ZpYEAlj+fWbRenNZPyUeLsRCJ0kGp5c05RPmzgz0g=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-HhvErKWQUQD7Y5skokTBsZVoXqRuoOCiDfJ5SY+trTE=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    meson
+    ninja
+    rustPlatform.cargoSetupHook
+    rustc
+    cargo
+    desktop-file-utils
+    openssl
+  ];
+
+  buildInputs = [
+    openssl
+    libadwaita
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A Bitwarden compatible client designed for mobile Linux ";
+    homepage = "https://bitritter.dev/";
+    changelog = "https://codeberg.org/Chfkch/bitritter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      Cameo007
+    ];
+    mainProgram = "bitritter";
+    platforms = lib.platforms.linux;
+  };
+})
