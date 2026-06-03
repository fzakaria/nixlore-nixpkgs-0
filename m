From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doc: document installIconsHook
Date: Wed, 03 Jun 2026 21:54:05 +0000
Message-ID: <527753.patch.e3d64884cf8d@nixpkgs.nixlore.dev>
In-Reply-To: <527753@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753/commits/e3d64884cf8dbce55233a08a2a51f3ea409cc5e3
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/installIconsHook.section.md | 213 ++++++++++++++++++++++++++
 doc/nav.json                          |   4 +
 doc/redirects.json                    |  33 ++++
 3 files changed, 250 insertions(+)
 create mode 100644 doc/hooks/installIconsHook.section.md

diff --git a/doc/hooks/installIconsHook.section.md b/doc/hooks/installIconsHook.section.md
new file mode 100644
index 000000000000..771d46dea58a
--- /dev/null
+++ b/doc/hooks/installIconsHook.section.md
@@ -0,0 +1,213 @@
+# installIconsHook {#install-icons-hook}
+
+This hook attempts to detect icons in a project, and install them in the [standard freedesktop locations](https://specifications.freedesktop.org/icon-theme/latest/#directory_layout)
+
+This hook runs in the [`postInstall`](#var-stdenv-postInstall) stdenv phase.
+
+This hook will install the icons to the stdenv-standard prefix location.
+
+:::{.note}
+This hook requires `__structuredAttrs` to be enabled.
+:::
+
+## Examples {#install-icons-hook-examples}
+
+:::{.example #exinstall-icons-hook-examples-manual}
+# Installing icons with manual specification
+
+Imagine a package source directory with the following layout:
+```
+$sourceRoot
+└── assets
+   ├── icon16.png
+   ├── icon32.png
+   ├── icon64.png
+   ├── icon126.png
+   ├── icon256.png
+   └── icon.svg
+```
+The following derivation would install the icons:
+```nix
+{
+  lib,
+  stdenv,
+  installIconsHook,
+  emptyDir,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "example1";
+  version = "1.0";
+
+  src = emptyDir;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installIconsHook
+  ];
+
+  # Paths are all relative to the derivations CWD
+  iconsToInstall = {
+    "16x16" = "asssets/icon16.png";
+    "32x32" = "asssets/icon32.png";
+    "64x64" = "assets/icon64.png";
+    "128x128" = "asssets/icon128.png";
+    "256x256" = "asssets/icon256.png";
+    "svg" = "assets/icon.svg";
+  };
+})
+```
+:::
+
+:::{.example #exinstall-icons-hook-examples-detection}
+# Installing icons with automatic detection
+This hook can also detect name matches for icons as well.
+
+Imagine a package source directory with the following layout:
+```
+$sourceRoot
+└── assets
+   └── icons
+      ├── icon16x16.png
+      ├── icon32x32.png
+      ├── icon64x64.png
+      ├── icon128x128.png
+      ├── icon256x256.png
+      └── icon.svg
+```
+The following derivation would detect the icons, and install them.
+```nix
+{
+  lib,
+  stdenv,
+  installIconsHook,
+  emptyDir,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "example2";
+  version = "1.0";
+
+  src = emptyDir;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    installIconsHook
+  ];
+
+  # Paths are all relative to the derivations CWD
+  #
+  # This narrows the search in case there are other
+  # potential matches in other directories
+  iconSearchDir = "assets/icons";
+})
+```
+:::
+
+## Variables controlling `installIconsHook` {#install-icons-hook-variables}
+
+### `installIconsHook` Exclusive Variables {#install-icons-hook-exclusive-variables}
+
+#### `iconsToInstall` {#install-icons-hook-icons-to-install}
+
+An attribute set of icons to install, and the path to install them from.
+This path is relative to the current working directory, usually [`sourceRoot`](#var-stdenv-sourceRoot).
+
+There are specific attributes that are looked at by the hook, any others will be ignored.
+
+All of the attributes are optional, and do not need to all be filled in. Any combination is valid.
+
+The following attributes interpreted as PNG images.
+
+* 8x8
+* 16x16
+* 32x32
+* 48x48
+* 64x64
+* 72x72
+* 96x96
+* 128x128
+* 256x256
+* 512x512
+
+The following other attributes are also accepted:
+
+* svg
+
+Path to an [SVG](https://en.wikipedia.org/wiki/SVG) file of the icon.
+
+* ico
+
+Path to an [ICO](https://en.wikipedia.org/wiki/ICO_(file_format)) archive of icons, usually created for Windows installations.
+This hook can unpack these archives and install the icons inside.
+
+
+The following attribute set informs the hook of icons that are at `$CWD/assets`, as well as an addtional icon that is fetched.
+The paths can be store paths, and do not need to be in the source directory.
+
+```
+iconsToInstall = {
+  "16x16" = "asssets/icon16.png";
+  "32x32" = "asssets/icon32.png";
+  "256x256" = "asssets/icon256.png";
+  "64x64" = fetchurl {
+    url = "somewebsite.com/icon.png";
+    hash = lib.fakeHash;
+  };
+  "svg" = "assets/icon.svg";
+  "ico" = "assets/icon.ico"
+};
+```
+
+#### `installIconsSearchDir` {#install-icons-hook-search-dir}
+
+The directory to search for icons in. This directory is relative to the current working directory, but can also be an absolute path or store directory.
+By default it is the current working directory.
+
+#### `installIconName` {#install-icons-name}
+
+The name to install the icons with. This is not usually needed, as by default it is set to the value of `meta.mainProgram.
+But if installing icons for something else, or for a program that is not the main program, this will set the names.
+
+```
+installIconName = "someProgram";
+```
+
+#### `extraIconsToInstall` {#install-icons-hook-extra}
+
+These are icons that do not fit in with the freedesktop hicolor standard.
+These icons will be placed at `$prefix/share/icons/$icon.png`.
+A single png and a single svg can be used as extra icons.
+This is due to how freedesktop specifies icon lookup.
+It is keyed by application name, and also only allows png and svg extensions.
+
+Examples of what these could be are very large icons and icons of non-standard sizes.
+
+```
+{
+  extraIconsToInstall = {
+    png = "assets/weird-icon.png";
+    svg = "assets/weird-icon.svg"
+  };
+}
+```
+#### `dontInstallIcons` {#install-icons-hook-dont}
+
+Disable automatic installing of icons.
+Allows usage of the Bash icon installation helpers.
+
+```nix
+{
+  dontInstallIcons = true;
+  postInstall = ''
+    installHicolorIcon "$out" "assets/icon1.png" "cool_program_name" "16x16"
+    installHicolorIcon "$out" "assets/icon2.png" "cool_program_name" "32x32"
+    installHicolorIcon "$out" "assets/icon3.png" "cool_program_name" "64x64"
+
+    installOtherIcon "$out" "assets/other.png" "cool_program_name.png"
+  '';
+}
+```
+
diff --git a/doc/nav.json b/doc/nav.json
index e14321b88635..4912ea833a10 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -477,6 +477,10 @@
                   "id": "installagentskills",
                   "file": "hooks/installAgentSkills.section.md"
                 },
+                {
+                  "id": "installiconshook",
+                  "file": "hooks/installIconsHook.section.md"
+                },
                 {
                   "id": "installshellfiles",
                   "file": "hooks/installShellFiles.section.md"
diff --git a/doc/redirects.json b/doc/redirects.json
index 817904ebb262..c5622c8bda90 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -146,6 +146,12 @@
   "fetchfromtangled": [
     "index.html#fetchfromtangled"
   ],
+  "exinstall-icons-hook-examples-detection": [
+    "index.html#exinstall-icons-hook-examples-detection"
+  ],
+  "exinstall-icons-hook-examples-manual": [
+    "index.html#exinstall-icons-hook-examples-manual"
+  ],
   "first-package-go": [
     "index.html#first-package-go"
   ],
@@ -179,6 +185,33 @@
   "installAgentSkills-installSkill-exampleusage": [
     "index.html#installAgentSkills-installSkill-exampleusage"
   ],
+  "install-icons-hook": [
+    "index.html#install-icons-hook"
+  ],
+  "install-icons-hook-dont": [
+    "index.html#install-icons-hook-dont"
+  ],
+  "install-icons-hook-examples": [
+    "index.html#install-icons-hook-examples"
+  ],
+  "install-icons-hook-exclusive-variables": [
+    "index.html#install-icons-hook-exclusive-variables"
+  ],
+  "install-icons-hook-extra": [
+    "index.html#install-icons-hook-extra"
+  ],
+  "install-icons-hook-icons-to-install": [
+    "index.html#install-icons-hook-icons-to-install"
+  ],
+  "install-icons-hook-search-dir": [
+    "index.html#install-icons-hook-search-dir"
+  ],
+  "install-icons-hook-variables": [
+    "index.html#install-icons-hook-variables"
+  ],
+  "install-icons-name": [
+    "index.html#install-icons-name"
+  ],
   "installfonts": [
     "index.html#installfonts"
   ],
