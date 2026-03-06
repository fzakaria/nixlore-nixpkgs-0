From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gnvim,gnvim-unwrapped: migrate to by-name
Date: Fri, 06 Mar 2026 21:14:14 +0000
Message-ID: <497361.patch.2510f245ffa3@nixpkgs.nixlore.dev>
In-Reply-To: <497361@nixpkgs.nixlore.dev>
References: <497361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497361/commits/2510f245ffa3a62fe3dedfc788992e308e5f7081
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/neovim/gnvim/default.nix          | 55 -------------------
 .../editors/neovim/gnvim/wrapper.nix          | 37 -------------
 pkgs/by-name/gn/gnvim-unwrapped/package.nix   | 55 +++++++++++++++++++
 pkgs/by-name/gn/gnvim/package.nix             | 37 +++++++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 92 insertions(+), 96 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/gnvim/default.nix
 delete mode 100644 pkgs/applications/editors/neovim/gnvim/wrapper.nix
 create mode 100644 pkgs/by-name/gn/gnvim-unwrapped/package.nix
 create mode 100644 pkgs/by-name/gn/gnvim/package.nix

diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
deleted file mode 100644
index 19ac86417e71..000000000000
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  glib,
-  gtk4,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "gnvim-unwrapped";
-  version = "0.3.1";
-
-  src = fetchFromGitHub {
-    owner = "vhakulinen";
-    repo = "gnvim";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-VyyHlyMW/9zYECobQwngFARQYqcoXmopyCHUwHolXfo=";
-  };
-
-  cargoHash = "sha256-+i4fFiuNmc2+aFyOW2FxRZXINN1XF0nDJVsFYnIHI24=";
-
-  nativeBuildInputs = [
-    pkg-config
-    # for the `glib-compile-resources` command
-    glib
-  ];
-  buildInputs = [
-    glib
-    gtk4
-  ];
-
-  # The default build script tries to get the version through Git, so we
-  # replace it
-  postPatch = ''
-    # Install the binary ourselves, since the Makefile doesn't have the path
-    # containing the target architecture
-    sed -e "/target\/release/d" -i Makefile
-  '';
-
-  postInstall = ''
-    make install PREFIX="${placeholder "out"}"
-  '';
-
-  # GTK fails to initialize
-  doCheck = false;
-
-  meta = {
-    description = "GUI for neovim, without any web bloat";
-    mainProgram = "gnvim";
-    homepage = "https://github.com/vhakulinen/gnvim";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ minijackson ];
-  };
-})
diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
deleted file mode 100644
index a8e99c265e7a..000000000000
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenv,
-  gnvim-unwrapped,
-  neovim,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation {
-  pname = "gnvim";
-  version = gnvim-unwrapped.version;
-  buildCommand = ''
-    makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
-      --prefix PATH : "${neovim}/bin" \
-      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
-  ''
-  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share"
-    ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
-
-    # copy and fix .desktop file
-    cp -r '${gnvim-unwrapped}/share/applications' "$out/share/applications"
-    # Sed needs a writable directory to do inplace modifications
-    chmod u+rw "$out/share/applications"
-    sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
-  '';
-
-  preferLocalBuild = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-  ];
-
-  passthru.unwrapped = gnvim-unwrapped;
-
-  inherit (gnvim-unwrapped) meta;
-}
diff --git a/pkgs/by-name/gn/gnvim-unwrapped/package.nix b/pkgs/by-name/gn/gnvim-unwrapped/package.nix
new file mode 100644
index 000000000000..19ac86417e71
--- /dev/null
+++ b/pkgs/by-name/gn/gnvim-unwrapped/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  gtk4,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gnvim-unwrapped";
+  version = "0.3.1";
+
+  src = fetchFromGitHub {
+    owner = "vhakulinen";
+    repo = "gnvim";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-VyyHlyMW/9zYECobQwngFARQYqcoXmopyCHUwHolXfo=";
+  };
+
+  cargoHash = "sha256-+i4fFiuNmc2+aFyOW2FxRZXINN1XF0nDJVsFYnIHI24=";
+
+  nativeBuildInputs = [
+    pkg-config
+    # for the `glib-compile-resources` command
+    glib
+  ];
+  buildInputs = [
+    glib
+    gtk4
+  ];
+
+  # The default build script tries to get the version through Git, so we
+  # replace it
+  postPatch = ''
+    # Install the binary ourselves, since the Makefile doesn't have the path
+    # containing the target architecture
+    sed -e "/target\/release/d" -i Makefile
+  '';
+
+  postInstall = ''
+    make install PREFIX="${placeholder "out"}"
+  '';
+
+  # GTK fails to initialize
+  doCheck = false;
+
+  meta = {
+    description = "GUI for neovim, without any web bloat";
+    mainProgram = "gnvim";
+    homepage = "https://github.com/vhakulinen/gnvim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ minijackson ];
+  };
+})
diff --git a/pkgs/by-name/gn/gnvim/package.nix b/pkgs/by-name/gn/gnvim/package.nix
new file mode 100644
index 000000000000..a8e99c265e7a
--- /dev/null
+++ b/pkgs/by-name/gn/gnvim/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenv,
+  gnvim-unwrapped,
+  neovim,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation {
+  pname = "gnvim";
+  version = gnvim-unwrapped.version;
+  buildCommand = ''
+    makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
+      --prefix PATH : "${neovim}/bin" \
+      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
+  ''
+  + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    mkdir -p "$out/share"
+    ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
+
+    # copy and fix .desktop file
+    cp -r '${gnvim-unwrapped}/share/applications' "$out/share/applications"
+    # Sed needs a writable directory to do inplace modifications
+    chmod u+rw "$out/share/applications"
+    sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
+  '';
+
+  preferLocalBuild = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  passthru.unwrapped = gnvim-unwrapped;
+
+  inherit (gnvim-unwrapped) meta;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3a4627bc111..91b4001307b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10774,10 +10774,6 @@ with pkgs;
   };
   neovim = wrapNeovim neovim-unwrapped { };
 
-  gnvim-unwrapped = callPackage ../applications/editors/neovim/gnvim { };
-
-  gnvim = callPackage ../applications/editors/neovim/gnvim/wrapper.nix { };
-
   virt-top = callPackage ../applications/virtualization/virt-top {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
