From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm: move to pkgs/by-name
Date: Sun, 23 Nov 2025 18:26:21 +0000
Message-ID: <464345.patch.bb84f79e07a5@nixpkgs.nixlore.dev>
In-Reply-To: <464345@nixpkgs.nixlore.dev>
References: <464345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464345/commits/bb84f79e07a52ae2f67025ae2495bf826fde7b69
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../display-managers/lightdm/default.nix      | 138 -----------------
 .../display-managers/lightdm/fix-paths.patch  |  13 --
 .../lightdm/use-regular-gettext.patch         |  13 --
 pkgs/by-name/li/lightdm/fix-paths.patch       |  13 ++
 pkgs/by-name/li/lightdm/package.nix           | 145 ++++++++++++++++++
 .../li/lightdm/use-regular-gettext.patch      |  13 ++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 171 insertions(+), 166 deletions(-)
 delete mode 100644 pkgs/applications/display-managers/lightdm/default.nix
 delete mode 100644 pkgs/applications/display-managers/lightdm/fix-paths.patch
 delete mode 100644 pkgs/applications/display-managers/lightdm/use-regular-gettext.patch
 create mode 100644 pkgs/by-name/li/lightdm/fix-paths.patch
 create mode 100644 pkgs/by-name/li/lightdm/package.nix
 create mode 100644 pkgs/by-name/li/lightdm/use-regular-gettext.patch

diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
deleted file mode 100644
index afd0337f0d75..000000000000
--- a/pkgs/applications/display-managers/lightdm/default.nix
+++ /dev/null
@@ -1,138 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPackages,
-  fetchFromGitHub,
-  nix-update-script,
-  replaceVars,
-  plymouth,
-  pam,
-  pkg-config,
-  autoreconfHook,
-  gettext,
-  libtool,
-  libxcb,
-  glib,
-  libXdmcp,
-  itstool,
-  intltool,
-  libxklavier,
-  libgcrypt,
-  audit,
-  busybox,
-  polkit,
-  accountsservice,
-  gtk-doc,
-  gobject-introspection,
-  vala,
-  fetchpatch,
-  withQt5 ? false,
-  qtbase,
-  yelp-tools,
-  yelp-xsl,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lightdm";
-  version = "1.32.0";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "canonical";
-    repo = "lightdm";
-    tag = version;
-    sha256 = "sha256-ttNlhWD0Ran4d3QvZ+PxbFbSUGMkfrRm+hJdQxIDJvM=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    yelp-tools
-    yelp-xsl
-    gobject-introspection
-    gtk-doc
-    intltool
-    itstool
-    libtool
-    pkg-config
-    vala
-  ];
-
-  buildInputs = [
-    accountsservice
-    audit
-    glib
-    libXdmcp
-    libgcrypt
-    libxcb
-    libxklavier
-    pam
-    polkit
-  ]
-  ++ lib.optional withQt5 qtbase;
-
-  patches = [
-    # Adds option to disable writing dmrc files
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/lightdm/raw/4cf0d2bed8d1c68970b0322ccd5dbbbb7a0b12bc/f/lightdm-1.25.1-disable_dmrc.patch";
-      sha256 = "06f7iabagrsiws2l75sx2jyljknr9js7ydn151p3qfi104d1541n";
-    })
-
-    # Hardcode plymouth to fix transitions.
-    # For some reason it can't find `plymouth`
-    # even when it's in PATH in environment.systemPackages.
-    (replaceVars ./fix-paths.patch {
-      plymouth = "${plymouth}/bin/plymouth";
-    })
-
-    # glib gettext is deprecated and broken, so use regular gettext instead
-    ./use-regular-gettext.patch
-  ];
-
-  dontWrapQtApps = true;
-
-  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
-
-  configureFlags = [
-    "--localstatedir=/var"
-    "--sysconfdir=/etc"
-    "--disable-tests"
-    "--disable-dmrc"
-  ]
-  ++ lib.optional withQt5 "--enable-liblightdm-qt5";
-
-  installFlags = [
-    "sysconfdir=${placeholder "out"}/etc"
-    "localstatedir=\${TMPDIR}"
-  ];
-
-  prePatch = ''
-    substituteInPlace autogen.sh \
-      --replace "which" "${buildPackages.busybox}/bin/which"
-
-    substituteInPlace src/shared-data-manager.c \
-      --replace /bin/rm ${busybox}/bin/rm
-  '';
-
-  postInstall = ''
-    rm -rf $out/etc/apparmor.d $out/etc/init $out/etc/pam.d
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = { inherit (nixosTests) lightdm; };
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/canonical/lightdm";
-    description = "Cross-desktop display manager";
-    platforms = platforms.linux;
-    license = licenses.gpl3;
-    teams = [ teams.pantheon ];
-  };
-}
diff --git a/pkgs/applications/display-managers/lightdm/fix-paths.patch b/pkgs/applications/display-managers/lightdm/fix-paths.patch
deleted file mode 100644
index 4498bc4d1a3e..000000000000
--- a/pkgs/applications/display-managers/lightdm/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/plymouth.c b/src/plymouth.c
-index d1ed91f4..318f9409 100644
---- a/src/plymouth.c
-+++ b/src/plymouth.c
-@@ -24,7 +24,7 @@ static gboolean has_active_vt = FALSE;
- static gboolean
- plymouth_run_command (const gchar *command, gint *exit_status)
- {
--    g_autofree gchar *command_line = g_strdup_printf ("plymouth %s", command);
-+    g_autofree gchar *command_line = g_strdup_printf ("@plymouth@ %s", command);
-     g_autoptr(GError) error = NULL;
-     gboolean result = g_spawn_command_line_sync (command_line, NULL, NULL, exit_status, &error);
- 
diff --git a/pkgs/applications/display-managers/lightdm/use-regular-gettext.patch b/pkgs/applications/display-managers/lightdm/use-regular-gettext.patch
deleted file mode 100644
index 78efed8bf8de..000000000000
--- a/pkgs/applications/display-managers/lightdm/use-regular-gettext.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure.ac b/configure.ac
-index 6f2e706f..6307dd59 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -195,6 +195,8 @@ dnl Internationalization
- dnl ###########################################################################
- 
- IT_PROG_INTLTOOL(0.35.0)
-+AM_GNU_GETTEXT([external])
-+AM_GNU_GETTEXT_VERSION([0.21])
- AC_SUBST(GETTEXT_PACKAGE, lightdm)
- AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE", Gettext package)
- 
diff --git a/pkgs/by-name/li/lightdm/fix-paths.patch b/pkgs/by-name/li/lightdm/fix-paths.patch
new file mode 100644
index 000000000000..4498bc4d1a3e
--- /dev/null
+++ b/pkgs/by-name/li/lightdm/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/src/plymouth.c b/src/plymouth.c
+index d1ed91f4..318f9409 100644
+--- a/src/plymouth.c
++++ b/src/plymouth.c
+@@ -24,7 +24,7 @@ static gboolean has_active_vt = FALSE;
+ static gboolean
+ plymouth_run_command (const gchar *command, gint *exit_status)
+ {
+-    g_autofree gchar *command_line = g_strdup_printf ("plymouth %s", command);
++    g_autofree gchar *command_line = g_strdup_printf ("@plymouth@ %s", command);
+     g_autoptr(GError) error = NULL;
+     gboolean result = g_spawn_command_line_sync (command_line, NULL, NULL, exit_status, &error);
+ 
diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
new file mode 100644
index 000000000000..49931a0ba5ed
--- /dev/null
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -0,0 +1,145 @@
+{
+  lib,
+  stdenv,
+  buildPackages,
+  fetchFromGitHub,
+  nix-update-script,
+  replaceVars,
+  plymouth,
+  pam,
+  pkg-config,
+  autoreconfHook,
+  gettext,
+  libtool,
+  libxcb,
+  glib,
+  libXdmcp,
+  itstool,
+  intltool,
+  libxklavier,
+  libgcrypt,
+  audit,
+  busybox,
+  polkit,
+  accountsservice,
+  gtk-doc,
+  gobject-introspection,
+  vala,
+  fetchpatch,
+  withQt5 ? false,
+  qt5,
+  yelp-tools,
+  yelp-xsl,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lightdm";
+  version = "1.32.0";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "canonical";
+    repo = "lightdm";
+    tag = finalAttrs.version;
+    sha256 = "sha256-ttNlhWD0Ran4d3QvZ+PxbFbSUGMkfrRm+hJdQxIDJvM=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    yelp-tools
+    yelp-xsl
+    gobject-introspection
+    gtk-doc
+    intltool
+    itstool
+    libtool
+    pkg-config
+    vala
+  ];
+
+  buildInputs = [
+    accountsservice
+    audit
+    glib
+    libXdmcp
+    libgcrypt
+    libxcb
+    libxklavier
+    pam
+    polkit
+  ]
+  ++ lib.optional withQt5 qt5.qtbase;
+
+  patches = [
+    # Adds option to disable writing dmrc files
+    (fetchpatch {
+      url = "https://src.fedoraproject.org/rpms/lightdm/raw/4cf0d2bed8d1c68970b0322ccd5dbbbb7a0b12bc/f/lightdm-1.25.1-disable_dmrc.patch";
+      hash = "sha256-NpASGgEhOjxuKME2f7RM2U5JvRRdl0OF5lHnp5aKxxk=";
+    })
+
+    # Hardcode plymouth to fix transitions.
+    # For some reason it can't find `plymouth`
+    # even when it's in PATH in environment.systemPackages.
+    (replaceVars ./fix-paths.patch {
+      plymouth = "${plymouth}/bin/plymouth";
+    })
+
+    # glib gettext is deprecated and broken, so use regular gettext instead
+    ./use-regular-gettext.patch
+  ];
+
+  dontWrapQtApps = true;
+
+  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+    "--disable-tests"
+    "--disable-dmrc"
+  ]
+  ++ lib.optional withQt5 "--enable-liblightdm-qt5";
+
+  installFlags = [
+    "sysconfdir=${placeholder "out"}/etc"
+    "localstatedir=\${TMPDIR}"
+  ];
+
+  prePatch = ''
+    substituteInPlace autogen.sh \
+      --replace "which" "${buildPackages.busybox}/bin/which"
+
+    substituteInPlace src/shared-data-manager.c \
+      --replace /bin/rm ${busybox}/bin/rm
+  '';
+
+  postInstall = ''
+    rm -rf $out/etc/apparmor.d $out/etc/init $out/etc/pam.d
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = { inherit (nixosTests) lightdm; };
+  };
+
+  meta = {
+    homepage = "https://github.com/canonical/lightdm";
+    description = "Cross-desktop display manager";
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      gpl3Plus
+      # and (
+      lgpl2Only
+      # or
+      lgpl3Only
+      # )
+    ];
+    teams = [ lib.teams.pantheon ];
+  };
+})
diff --git a/pkgs/by-name/li/lightdm/use-regular-gettext.patch b/pkgs/by-name/li/lightdm/use-regular-gettext.patch
new file mode 100644
index 000000000000..78efed8bf8de
--- /dev/null
+++ b/pkgs/by-name/li/lightdm/use-regular-gettext.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 6f2e706f..6307dd59 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -195,6 +195,8 @@ dnl Internationalization
+ dnl ###########################################################################
+ 
+ IT_PROG_INTLTOOL(0.35.0)
++AM_GNU_GETTEXT([external])
++AM_GNU_GETTEXT_VERSION([0.21])
+ AC_SUBST(GETTEXT_PACKAGE, lightdm)
+ AC_DEFINE_UNQUOTED(GETTEXT_PACKAGE, "$GETTEXT_PACKAGE", Gettext package)
+ 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d6f79d95a0..85abe919ad40 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12160,8 +12160,6 @@ with pkgs;
     stdenv = stdenv_32bit;
   };
 
-  lightdm = libsForQt5.callPackage ../applications/display-managers/lightdm { };
-
   lightdm_qt = lightdm.override { withQt5 = true; };
 
   lightdm-gtk-greeter = callPackage ../applications/display-managers/lightdm/gtk-greeter.nix {
