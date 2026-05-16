From: "3nln" <javohirtech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spelling-bee: init at 0.1.5
Date: Sat, 16 May 2026 11:51:45 +0000
Message-ID: <520874.patch.1f77415f719d@nixpkgs.nixlore.dev>
In-Reply-To: <520874@nixpkgs.nixlore.dev>
References: <520874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520874/commits/1f77415f719d0f2168e092936174b940a9406f24
X-GitHub-Login: 3nln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GJS/GTK4/libadwaita word puzzle game for building English vocabulary
by forming words from a set of letters.

Upstream: https://github.com/josephmawa/SpellingBee
---
 maintainers/maintainer-list.nix          |  6 ++
 pkgs/by-name/sp/spelling-bee/package.nix | 76 ++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/sp/spelling-bee/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cb8b35d2f483..053ae46f7aa4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -233,6 +233,12 @@
     github = "3JlOy-PYCCKUi";
     githubId = 46464602;
   };
+  _3nln = {
+    email = "javohirtech@gmail.com";
+    github = "3nln";
+    githubId = 73842170;
+    name = "Javokhir Gulomjonov";
+  };
   _3noch = {
     email = "eacameron@gmail.com";
     github = "3noch";
diff --git a/pkgs/by-name/sp/spelling-bee/package.nix b/pkgs/by-name/sp/spelling-bee/package.nix
new file mode 100644
index 000000000000..cafb89ed8ad2
--- /dev/null
+++ b/pkgs/by-name/sp/spelling-bee/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  appstream,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gjs,
+  glib,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  meson,
+  ninja,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spelling-bee";
+  version = "0.1.5";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "josephmawa";
+    repo = "SpellingBee";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ZV6N4a67wW41yXCDO7WHq37rdG2W7wFc+9fXEPxn2Lc=";
+  };
+
+  # GJS uses programInvocationName basename to find the gresource files
+  # (`<name>.src.gresource`, `<name>.data.gresource`). wrapGAppsHook4 renames
+  # the wrapped binary to `.<name>-wrapped`, which breaks the lookup.
+  # Override _findEffectiveEntryPointName so the original name is used.
+  postPatch = ''
+    sed -i "/^imports.package.init/i imports.package._findEffectiveEntryPointName = () => 'io.github.josephmawa.SpellingBee';" \
+      src/bin/io.github.josephmawa.SpellingBee.in
+  '';
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    appstream
+    desktop-file-utils
+    gjs
+    glib
+    gobject-introspection
+    gtk4
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gjs
+    glib
+    gtk4
+    libadwaita
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Word puzzle game for building English vocabulary";
+    homepage = "https://github.com/josephmawa/SpellingBee";
+    changelog = "https://github.com/josephmawa/SpellingBee/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "io.github.josephmawa.SpellingBee";
+    maintainers = with lib.maintainers; [ _3nln ];
+    platforms = lib.platforms.linux;
+  };
+})
