From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gtk-gnutella: rename from gtkgnutella
Date: Wed, 20 May 2026 23:59:37 +0000
Message-ID: <522424.patch.d6c593d19759@nixpkgs.nixlore.dev>
In-Reply-To: <522424@nixpkgs.nixlore.dev>
References: <522424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522424/commits/d6c593d1975948a69c064b14119b2afe50a41d97
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aligns better with repology project:

https://repology.org/project/gtk-gnutella/versions
---
 pkgs/by-name/gt/gtk-gnutella/package.nix | 73 ++++++++++++++++++++++++
 pkgs/by-name/gt/gtkgnutella/package.nix  | 73 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 3 files changed, 74 insertions(+), 73 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtk-gnutella/package.nix
 delete mode 100644 pkgs/by-name/gt/gtkgnutella/package.nix

diff --git a/pkgs/by-name/gt/gtk-gnutella/package.nix b/pkgs/by-name/gt/gtk-gnutella/package.nix
new file mode 100644
index 000000000000..eb22ca254827
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-gnutella/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  bison,
+  desktop-file-utils,
+  gettext,
+  pkg-config,
+  glib,
+  gtk2,
+  libxml2,
+  libbfd,
+  zlib,
+  gnutls,
+  enableGui ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gtk-gnutella";
+  version = "1.2.2";
+
+  src = fetchFromGitHub {
+    owner = "gtk-gnutella";
+    repo = "gtk-gnutella";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-LbSUdU+a9G8qL7gCZVJQ6UQMATpOMtktY6FeOkUuaYI=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    desktop-file-utils
+    gettext
+    pkg-config
+  ];
+  buildInputs = [
+    glib
+    gnutls
+    libbfd
+    libxml2
+    zlib
+  ]
+  ++ lib.optionals enableGui [
+    gtk2
+  ];
+
+  configureScript = "./build.sh";
+  configureFlags = [
+    "--configure-only"
+    # See https://sourceforge.net/p/gtk-gnutella/bugs/555/
+    "--disable-malloc"
+  ]
+  ++ lib.optionals (!enableGui) [
+    "--topless"
+  ];
+
+  enableParallelBuilding = true;
+
+  postInstall = ''
+    install -Dm0444 src/gtk-gnutella.man $out/share/man/man1/gtk-gnutella.1
+  '';
+
+  meta = {
+    description = "GTK Gnutella client, optimized for speed and scalability";
+    mainProgram = "gtk-gnutella";
+    homepage = "https://gtk-gnutella.sourceforge.net/"; # Code: https://github.com/gtk-gnutella/gtk-gnutella
+    changelog = "https://raw.githubusercontent.com/gtk-gnutella/gtk-gnutella/v${finalAttrs.version}/ChangeLog";
+    maintainers = [ lib.maintainers.doronbehar ];
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    # The last successful Darwin Hydra build was in 2023
+    broken = stdenv.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/by-name/gt/gtkgnutella/package.nix b/pkgs/by-name/gt/gtkgnutella/package.nix
deleted file mode 100644
index eb22ca254827..000000000000
--- a/pkgs/by-name/gt/gtkgnutella/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  bison,
-  desktop-file-utils,
-  gettext,
-  pkg-config,
-  glib,
-  gtk2,
-  libxml2,
-  libbfd,
-  zlib,
-  gnutls,
-  enableGui ? true,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gtk-gnutella";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "gtk-gnutella";
-    repo = "gtk-gnutella";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-LbSUdU+a9G8qL7gCZVJQ6UQMATpOMtktY6FeOkUuaYI=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    desktop-file-utils
-    gettext
-    pkg-config
-  ];
-  buildInputs = [
-    glib
-    gnutls
-    libbfd
-    libxml2
-    zlib
-  ]
-  ++ lib.optionals enableGui [
-    gtk2
-  ];
-
-  configureScript = "./build.sh";
-  configureFlags = [
-    "--configure-only"
-    # See https://sourceforge.net/p/gtk-gnutella/bugs/555/
-    "--disable-malloc"
-  ]
-  ++ lib.optionals (!enableGui) [
-    "--topless"
-  ];
-
-  enableParallelBuilding = true;
-
-  postInstall = ''
-    install -Dm0444 src/gtk-gnutella.man $out/share/man/man1/gtk-gnutella.1
-  '';
-
-  meta = {
-    description = "GTK Gnutella client, optimized for speed and scalability";
-    mainProgram = "gtk-gnutella";
-    homepage = "https://gtk-gnutella.sourceforge.net/"; # Code: https://github.com/gtk-gnutella/gtk-gnutella
-    changelog = "https://raw.githubusercontent.com/gtk-gnutella/gtk-gnutella/v${finalAttrs.version}/ChangeLog";
-    maintainers = [ lib.maintainers.doronbehar ];
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 51bb2987a152..8c66d19b1f61 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -923,6 +923,7 @@ mapAliases {
   gsettings-qt = lomiri.gsettings-qt; # Added 2025-12-06
   gtkcord4 = throw "'gtkcord4' has been renamed to/replaced by 'dissent'"; # Converted to throw 2025-10-27
   gtkextra = throw "'gtkextra' has been removed due to lack of maintenance upstream."; # Added 2025-06-10
+  gtkgnutella = gtk-gnutella; # Added 2026-05-21
   gtuber = throw "'gtuber' has been removed due to being discontinued by upstream."; # Added 2025-12-12
   guile-disarchive = throw "'guile-disarchive' has been renamed to/replaced by 'disarchive'"; # Converted to throw 2025-10-27
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
