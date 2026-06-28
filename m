From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cosmic-ext-pinentry: init at 0-unstable-2026-06-28
Date: Sun, 28 Jun 2026 20:57:55 +0000
Message-ID: <536442.patch.fa6e77e1460c@nixpkgs.nixlore.dev>
In-Reply-To: <536442@nixpkgs.nixlore.dev>
References: <536442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536442/commits/fa6e77e1460cbf914dbd3b5f10bcb1313966f3ec
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-pinentry/package.nix        | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-pinentry/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-pinentry/package.nix b/pkgs/by-name/co/cosmic-ext-pinentry/package.nix
new file mode 100644
index 000000000000..1e236c316b32
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-pinentry/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromCodeberg,
+  libcosmicAppHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "cosmic-ext-pinentry";
+  version = "0-unstable-2026-06-28";
+
+  src = fetchFromCodeberg {
+    owner = "Pandapip1";
+    repo = "cosmic-ext-pinentry";
+    rev = "24ee24bee7870c4e820df95fc0ec26fcdbec1177";
+    hash = "sha256-Klu1++j/YOzU1WO2MtAYe4JtnzV+aWRX5POvXK2JDE4=";
+  };
+
+  cargoHash = "sha256-JfjtAwzxUTO1HWyDv2U/wCvWTzkqcmHE7YuWeu8FAzQ=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  separateDebugInfo = true;
+
+  nativeBuildInputs = [
+    libcosmicAppHook
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Third-party libcosmic-based pinentry program";
+    homepage = "https://codeberg.org/Pandapip1/cosmic-ext-pinentry";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "cosmic-ext-pinentry";
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
