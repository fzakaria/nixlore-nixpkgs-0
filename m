From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] anthy-unicode: rename from anthy
Date: Tue, 04 Aug 2026 02:17:12 +0000
Message-ID: <549008.patch.1765e9152a6b@nixpkgs.nixlore.dev>
In-Reply-To: <549008@nixpkgs.nixlore.dev>
References: <549008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549008/commits/1765e9152a6bd2ed31b5ce068307733bad55d593
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release note assisted by claude
---
 doc/release-notes/rl-2705.section.md          | 17 ++++++++
 pkgs/by-name/an/anthy-unicode/package.nix     | 42 +++++++++++++++++++
 pkgs/by-name/an/anthy/package.nix             | 39 -----------------
 pkgs/by-name/fc/fcitx5-anthy/package.nix      |  4 +-
 pkgs/by-name/ma/maliit-keyboard/package.nix   |  4 +-
 pkgs/by-name/ui/uim/package.nix               |  4 +-
 .../ibus-engines/ibus-anthy/default.nix       |  6 +--
 pkgs/top-level/aliases.nix                    |  1 +
 8 files changed, 69 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/an/anthy-unicode/package.nix
 delete mode 100644 pkgs/by-name/an/anthy/package.nix

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..b2872691ea6b 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -30,6 +30,23 @@
   If a `BackupStorageLocation` or `VolumeSnapshotLocation` uses `spec.config.credentialsFile`, switch to a Kubernetes Secret referenced by `spec.credential`.
   See the [upstream release notes](https://github.com/velero-io/velero/releases/tag/v1.19.0#breaking-changes).
 
+- `anthy` has been renamed to `anthy-unicode` and now builds the maintained [anthy-unicode](https://github.com/fujiwarat/anthy-unicode) fork, as the original Anthy is no longer developed.
+  The fork uses UTF-8 instead of EUC-JP and renames almost everything it installs:
+  - The programs are now `anthy-agent-unicode`, `anthy-dic-tool-unicode` and `anthy-morphological-analyzer-unicode`. They use UTF-8; only `anthy-dic-tool-unicode` accepts `--eucjp` for EUC-JP input and output.
+  - The libraries are now `libanthy-unicode`, `libanthydic-unicode` and `libanthyinput-unicode`, in the `anthy-unicode` pkg-config module. Update code that links `-lanthy` or looks for the `anthy` pkg-config module.
+  - The system configuration file is now `etc/anthy-unicode.conf`, and the dictionary data is in `share/anthy-unicode`.
+  - User dictionaries and learning history now live in `$XDG_CONFIG_HOME/anthy` (default `~/.config/anthy`) instead of `~/.anthy`.
+    Anthy still reads dictionaries in `~/.anthy`, but not the learning history.
+    Move both to the new directory:
+
+    ```ShellSession
+      $ anthy-dic-tool-unicode --migrate
+      $ mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}/anthy"
+      $ mv ~/.anthy/last-record* "${XDG_CONFIG_HOME:-$HOME/.config}/anthy/"
+    ```
+
+    `--migrate` adds the words from `~/.anthy/private_words_default` to `${XDG_CONFIG_HOME:-$HOME/.config}/anthy/private_words_default` and renames the old file.
+
 - `nitrotpm-tools` has been updated from 1.1.2 to 2.0.0, which contains several breaking changes:
   - `nitro-tpm-attest` now needs the kernel resource manager `/dev/tpmrm0`, and `TPM_RESOURCE_MANAGER_DEVICE` sets its path.
   - On kernels before 6.3, `nitro-tpm-attest` also needs `/dev/tpm0`, and `TPM_DEVICE` now only sets the path of this device.
diff --git a/pkgs/by-name/an/anthy-unicode/package.nix b/pkgs/by-name/an/anthy-unicode/package.nix
new file mode 100644
index 000000000000..ed0702f3c316
--- /dev/null
+++ b/pkgs/by-name/an/anthy-unicode/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "anthy-unicode";
+  version = "1.0.0.20260213";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  meta = {
+    description = "Hiragana text to Kana Kanji mixed text Japanese input method";
+    homepage = "https://github.com/fujiwarat/anthy-unicode";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+
+  src = fetchFromGitHub {
+    owner = "fujiwarat";
+    repo = "anthy-unicode";
+    rev = finalAttrs.version;
+    hash = "sha256-lyd6cvuddQa535ZXhng6iQbP9cwfPXWXBEsqOEsjkHI=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  postPatch = ''
+    substituteInPlace configure.ac \
+      --replace-fail 'date +.%Y%m%d' 'echo .${lib.last (lib.splitVersion finalAttrs.version)}'
+  '';
+})
diff --git a/pkgs/by-name/an/anthy/package.nix b/pkgs/by-name/an/anthy/package.nix
deleted file mode 100644
index c747e167ec4d..000000000000
--- a/pkgs/by-name/an/anthy/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf,
-  automake,
-  libtool,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "anthy";
-  version = "1.0.0.20260213";
-  __stucturedAttrs = true;
-
-  meta = {
-    description = "Hiragana text to Kana Kanji mixed text Japanese input method";
-    homepage = "https://web.archive.org/web/20250404073626/https://osdn.net/projects/anthy/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-
-  src = fetchFromGitHub {
-    owner = "fujiwarat";
-    repo = "anthy-unicode";
-    rev = finalAttrs.version;
-    hash = "sha256-lyd6cvuddQa535ZXhng6iQbP9cwfPXWXBEsqOEsjkHI=";
-  };
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    libtool
-  ];
-
-  configurePhase = ''
-    ./autogen.sh --prefix="$out"
-  '';
-})
diff --git a/pkgs/by-name/fc/fcitx5-anthy/package.nix b/pkgs/by-name/fc/fcitx5-anthy/package.nix
index 919c6870b0d6..45e7beea1c19 100644
--- a/pkgs/by-name/fc/fcitx5-anthy/package.nix
+++ b/pkgs/by-name/fc/fcitx5-anthy/package.nix
@@ -6,7 +6,7 @@
   kdePackages,
   pkg-config,
   fcitx5,
-  anthy,
+  anthy-unicode,
   gettext,
   zstd,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     fcitx5
-    anthy
+    anthy-unicode
   ];
 
   meta = {
diff --git a/pkgs/by-name/ma/maliit-keyboard/package.nix b/pkgs/by-name/ma/maliit-keyboard/package.nix
index 9b8e637cc77d..583e2cceb1f8 100644
--- a/pkgs/by-name/ma/maliit-keyboard/package.nix
+++ b/pkgs/by-name/ma/maliit-keyboard/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
 
-  anthy,
+  anthy-unicode,
   hunspell,
   libchewing,
   libpinyin,
@@ -32,7 +32,7 @@ stdenv.mkDerivation {
   '';
 
   buildInputs = [
-    anthy
+    anthy-unicode
     hunspell
     libchewing
     libpinyin
diff --git a/pkgs/by-name/ui/uim/package.nix b/pkgs/by-name/ui/uim/package.nix
index 7c026f885d0e..b33fc094afc6 100644
--- a/pkgs/by-name/ui/uim/package.nix
+++ b/pkgs/by-name/ui/uim/package.nix
@@ -16,7 +16,7 @@
   m17n_db,
   expat,
   withAnthy ? true,
-  anthy,
+  anthy-unicode,
   withGtk ? true,
   withGtk3 ? withGtk,
   gtk3,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     m17n_db
     expat
   ]
-  ++ lib.optional withAnthy anthy
+  ++ lib.optional withAnthy anthy-unicode
   ++ lib.optional withGtk3 gtk3
   ++ lib.optional withGtk4 gtk4
   ++ lib.optionals withQt5 [
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
index 56629cb84f44..cff4e3f28753 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
@@ -5,7 +5,7 @@
   gettext,
   pkg-config,
   wrapGAppsHook3,
-  anthy,
+  anthy-unicode,
   ibus,
   glib,
   gobject-introspection,
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
-    anthy
+    anthy-unicode
     glib
     gtk3
     ibus
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   configureFlags = [
-    "--with-anthy-zipcode=${anthy}/share/anthy/zipcode.t"
+    "--with-anthy-zipcode=${anthy-unicode}/share/anthy-unicode/zipcode.t"
   ];
 
   postFixup = ''
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 542e7cfe2974..afa0e79562b5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -327,6 +327,7 @@ mapAliases {
   ant-bloody-theme = throw "'ant-bloody-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   ant-nebula-theme = throw "'ant-nebula-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   ant-theme = throw "'ant-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  anthy = warnAlias "'anthy' has been renamed to 'anthy-unicode'" anthy-unicode; # Added 2026-12-03
   antibody = throw "antibody has been removed because it was deprecated and archived upstream. Consider using antidote instead"; # Added 2026-01-16
   antigravity = warnAlias "'antigravity' has been renamed to 'antigravity-ide'" antigravity-ide; # Added 2026-05-20
   antigravity-fhs = warnAlias "'antigravity-fhs' has been renamed to 'antigravity-ide-fhs'" antigravity-ide-fhs; # Added 2026-05-20
