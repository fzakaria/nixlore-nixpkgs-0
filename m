From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convey: init at 50.2-1
Date: Sat, 26 Sep 2026 10:49:24 +0000
Message-ID: <567143.patch.3da6fd3924e0@nixpkgs.nixlore.dev>
In-Reply-To: <567143@nixpkgs.nixlore.dev>
References: <567143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567143/commits/3da6fd3924e075259f0ebd4a08bd777c48733693
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convey/package.nix | 161 +++++++++++++++++++++++++++++
 1 file changed, 161 insertions(+)
 create mode 100644 pkgs/by-name/co/convey/package.nix

diff --git a/pkgs/by-name/co/convey/package.nix b/pkgs/by-name/co/convey/package.nix
new file mode 100644
index 000000000000..3af8f7197948
--- /dev/null
+++ b/pkgs/by-name/co/convey/package.nix
@@ -0,0 +1,161 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  gtk4,
+  vala,
+  enchant,
+  wrapGAppsHook3,
+  meson,
+  ninja,
+  desktop-file-utils,
+  gnome-online-accounts,
+  gsettings-desktop-schemas,
+  adwaita-icon-theme,
+  libpeas2,
+  libsecret,
+  gmime3,
+  isocodes,
+  icu,
+  libxml2,
+  gettext,
+  sqlite,
+  json-glib,
+  itstool,
+  libgee,
+  webkitgtk_6_0,
+  python3,
+  gnutls,
+  cacert,
+  xvfb-run,
+  glibcLocales,
+  dbus,
+  shared-mime-info,
+  libunwind,
+  folks,
+  glib-networking,
+  gobject-introspection,
+  gspell,
+  libstemmer,
+  libytnef,
+  libhandy,
+  gsound,
+  cmake,
+  gcr_4,
+  libspelling,
+  libadwaita,
+  gst_all_1,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "convey";
+  version = "50.2-1";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "donnybeelo";
+    repo = "convey";
+    tag = finalAttrs.version;
+    hash = "sha256-YFdAhC7xPGaqEdDuv1Kb6b1NHjivfkc+TnXEGhpkdQw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    gettext
+    gobject-introspection
+    itstool
+    libxml2 # for xmllint for xml-stripblanks preprocessing
+    meson
+    ninja
+    pkg-config
+    python3
+    vala
+    wrapGAppsHook3
+    cmake
+  ];
+
+  buildInputs = [
+    adwaita-icon-theme
+    enchant
+    folks
+    gcr_4
+    glib-networking
+    gmime3
+    gnome-online-accounts
+    gsettings-desktop-schemas
+    gsound
+    gspell
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-base
+    gtk4
+    icu
+    isocodes
+    json-glib
+    libadwaita
+    libgee
+    libhandy
+    libpeas2
+    libsecret
+    libspelling
+    libstemmer
+    libunwind
+    libxml2
+    libytnef
+    sqlite
+    webkitgtk_6_0
+  ];
+
+  nativeCheckInputs = [
+    dbus
+    gnutls # for certtool
+    cacert # trust store for glib-networking
+    xvfb-run
+    glibcLocales # required by Geary.ImapDb.DatabaseTest/utf8_case_insensitive_collation
+  ];
+
+  mesonFlags = [
+    "-Dprofile=release"
+    "-Dcontractor=enabled" # install the contractor file (Pantheon specific)
+  ];
+
+  postPatch = ''
+    chmod +x build-aux/git_version.py
+    patchShebangs build-aux/git_version.py
+    chmod +x desktop/convey-attach
+  '';
+
+  # Some tests time out.
+  doCheck = false;
+
+  checkPhase = ''
+    runHook preCheck
+
+    NO_AT_BRIDGE=1 \
+    GIO_EXTRA_MODULES=$GIO_EXTRA_MODULES:${glib-networking}/lib/gio/modules \
+    HOME=$TMPDIR \
+    XDG_DATA_DIRS=$XDG_DATA_DIRS:${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:${shared-mime-info}/share:${folks}/share/gsettings-schemas/${folks.name} \
+    xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      meson test -v --no-stdsplit
+
+    runHook postCheck
+  '';
+
+  preFixup = ''
+    # Add geary to path for geary-attach
+    gappsWrapperArgs+=(--prefix PATH : "$out/bin")
+  '';
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/donnybeelo/convey";
+    changelog = "https://gitlab.gnome.org/donnybeelo/convey/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
+    description = "Mail client for GNOME 3";
+    teams = [ lib.teams.gnome ];
+    license = lib.licenses.lgpl21Plus;
+    platforms = lib.platforms.linux;
+  };
+})
