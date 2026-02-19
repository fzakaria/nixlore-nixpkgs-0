From: "Mr.Banana Egg" <183596302+Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk-nocsd: init at version 4.8
Date: Thu, 19 Feb 2026 13:36:26 +0000
Message-ID: <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
In-Reply-To: <492094@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094/commits/1c578d7704874fc81fce2114b6034b6e013449c5
X-GitHub-Login: Mr-Banana-Egg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Sandro <sandro.jaeckel@gmail.com>
Co-Authored-By: LordMZTE <lord@mzte.de>
---
 pkgs/by-name/gt/gtk-nocsd/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk-nocsd/package.nix

diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
new file mode 100644
index 000000000000..abb7c41fe844
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-nocsd/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  libadwaita,
+  glib,
+  patchelf,
+  pkg-config,
+  fetchFromGitea,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gtk-nocsd";
+  version = "4.8";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "MorsMortium";
+    repo = "GTK-NoCSD";
+    tag = version;
+    hash = "sha256-ZFKTHPolSMWQd03LzHB/n6SdvNQy+NBRAxMQLGgZNOg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    libadwaita
+    glib
+  ];
+
+  makeFlags = [
+    "DESTDIR=$(out)"
+    "PREFIX=" # don't prepend /usr/local to paths
+    "NOOPT=1" # don't install /opt symlink flatpak workaround, which has no use with Nix
+    "NODOC=1" # don't install examples for a system-wide installation using profile.d files
+  ];
+
+  postFixup = ''
+    patchelf --add-rpath \
+      ${
+        lib.makeLibraryPath [
+          glib
+          libadwaita
+        ]
+      } \
+      "$out/lib/libgtk-nocsd.so.0"
+  '';
+
+  meta = {
+    description = "LD_PRELOAD library to disable CSD in GTK3/4, LibHandy, and LibAdwaita apps";
+    homepage = "https://codeberg.org/MorsMortium/GTK-NoCSD";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mrbananaegg ];
+    platforms = lib.platforms.linux;
+  };
+
+}
