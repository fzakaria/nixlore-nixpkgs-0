From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-fido2-manager: init at 0-unstable-2026-06-08
Date: Sun, 28 Jun 2026 16:57:56 +0000
Message-ID: <536366.patch.fc69779d23ea@nixpkgs.nixlore.dev>
In-Reply-To: <536366@nixpkgs.nixlore.dev>
References: <536366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536366/commits/fc69779d23ea8fa1ad5d30a3246563ca8bc4c880
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-fido2-manager/package.nix   | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-fido2-manager/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-fido2-manager/package.nix b/pkgs/by-name/co/cosmic-ext-fido2-manager/package.nix
new file mode 100644
index 000000000000..889e506c47a4
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-fido2-manager/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromCodeberg,
+  libcosmicAppHook,
+  pkg-config,
+  udev,
+  libsodium,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-fido2-manager";
+  version = "0-unstable-2026-06-08";
+
+  src = fetchFromCodeberg {
+    owner = "Pandapip1";
+    repo = "cosmic-ext-fido2-manager";
+    rev = "19650d90adcece13c98a566c76880bdfdae6f5a5";
+    hash = "sha256-PE4ukwBw8eIc2k8ci9TCojJRhiZfP18CzFaIrz1uiJY=";
+  };
+
+  cargoHash = "sha256-l2He1e/d9raLHRlEnZUbnclW1ivtuo2dfAmWQtWMCgY=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+    pkg-config
+  ];
+  buildInputs = [
+    udev
+    libsodium
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Third-party COSMIC passkey manager";
+    homepage = "https://codeberg.org/Pandapip1/cosmic-ext-fido2-manager";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-fido2-manager";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
