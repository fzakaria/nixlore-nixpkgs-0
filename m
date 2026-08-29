From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs: Rename qobuz-player to qobine
Date: Sat, 29 Aug 2026 01:48:59 +0000
Message-ID: <557578.patch.e08a23955a98@nixpkgs.nixlore.dev>
In-Reply-To: <557578@nixpkgs.nixlore.dev>
References: <557578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557578/commits/e08a23955a98eb81ea178612147b564d31388089
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/qo/qobine/package.nix       | 48 ++++++++++++++++++++++++
 pkgs/by-name/qo/qobuz-player/package.nix | 48 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 49 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/qo/qobine/package.nix
 delete mode 100644 pkgs/by-name/qo/qobuz-player/package.nix

diff --git a/pkgs/by-name/qo/qobine/package.nix b/pkgs/by-name/qo/qobine/package.nix
new file mode 100644
index 000000000000..89261a306cd3
--- /dev/null
+++ b/pkgs/by-name/qo/qobine/package.nix
@@ -0,0 +1,48 @@
+{
+  alsa-lib,
+  fetchFromGitHub,
+  lib,
+  openssl,
+  pkg-config,
+  protobuf,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "qobine";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "SofusA";
+    repo = "qobine";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uslU/HQognLMNz/w9hMdtpzby2neE+VC8Y+RV2XMd7Q=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  cargoHash = "sha256-vcII4SDE5zOgzS83CCLhffc7OEksmcMtXYb76r6M1JM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs = [
+    alsa-lib
+    openssl
+  ];
+
+  meta = {
+    description = "Tui, web and rfid player for Qobuz";
+    homepage = "https://github.com/SofusA/qobine";
+    changelog = "https://github.com/SofusA/qobine/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qobuz-player";
+  };
+})
diff --git a/pkgs/by-name/qo/qobuz-player/package.nix b/pkgs/by-name/qo/qobuz-player/package.nix
deleted file mode 100644
index 102d46e34269..000000000000
--- a/pkgs/by-name/qo/qobuz-player/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  alsa-lib,
-  fetchFromGitHub,
-  lib,
-  openssl,
-  pkg-config,
-  protobuf,
-  rustPlatform,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "qobuz-player";
-  version = "0.9.0";
-
-  src = fetchFromGitHub {
-    owner = "SofusA";
-    repo = "qobuz-player";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-uslU/HQognLMNz/w9hMdtpzby2neE+VC8Y+RV2XMd7Q=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  cargoHash = "sha256-vcII4SDE5zOgzS83CCLhffc7OEksmcMtXYb76r6M1JM=";
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-  ];
-
-  buildInputs = [
-    alsa-lib
-    openssl
-  ];
-
-  meta = {
-    description = "Tui, web and rfid player for Qobuz";
-    homepage = "https://github.com/SofusA/qobuz-player";
-    changelog = "https://github.com/SofusA/qobuz-player/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      felixsinger
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "qobuz-player";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5a2a5eaade61..33e911936b6a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2117,6 +2117,7 @@ mapAliases {
   qMasterPassword-wayland = warnAlias "'qMasterPassword-wayland' has been renamed to/replaced by 'qmasterpassword-wayland'" qmasterpassword-wayland; # Added 2026-02-01
   qmenumodel = warnAlias "'qmenumodel' has been renamed to 'libsForQt5.qmenumodel'" libsForQt5.qmenumodel; # Added 2026-03-26
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
+  qobuz-player = throw "'qobuz-player' has been renamed to 'qobine'";
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
   qscintilla = throw "'qscintilla' has been renamed to/replaced by 'libsForQt5.qscintilla'"; # Converted to throw 2025-10-27
   qscintilla-qt6 = throw "'qscintilla-qt6' has been renamed to/replaced by 'qt6Packages.qscintilla'"; # Converted to throw 2025-10-27
