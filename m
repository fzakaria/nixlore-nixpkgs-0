From: =?utf-8?b?4Y6g4Y6hLiDQhc+1cmfPtSDRtGljdG9y?= <ser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] slimpris2: init at 4.0.2
Date: Fri, 31 Jul 2026 14:35:57 +0000
Message-ID: <547785.patch.0ea3453636ad@nixpkgs.nixlore.dev>
In-Reply-To: <547785@nixpkgs.nixlore.dev>
References: <547785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547785/commits/0ea3453636adb6ca424adc7bb2d0da13d1d06ec8
X-GitHub-Login: ser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimpris2/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/sl/slimpris2/package.nix

diff --git a/pkgs/by-name/sl/slimpris2/package.nix b/pkgs/by-name/sl/slimpris2/package.nix
new file mode 100644
index 000000000000..5db6c8343dee
--- /dev/null
+++ b/pkgs/by-name/sl/slimpris2/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  autoreconfHook,
+  gettext,
+  intltool,
+  pandoc,
+  pkg-config,
+  wrapGAppsHook3,
+  gobject-introspection,
+  glib,
+  libsoup_3,
+  systemd,
+}:
+python3Packages.buildPythonApplication {
+  pname = "slimpris2";
+  version = "4.0.2";
+  pyproject = false;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mavit";
+    repo = "slimpris2";
+    tag = "4.0.2";
+    hash = "sha256-ho3iFWW+qj+nwPlY8VIvqZ9NBI95Cuosk4ibXvp1XYA=";
+  };
+
+  postPatch = ''
+    sed -i '/AC_OUTPUT/i \
+    AC_CONFIG_MACRO_DIRS([m4])\
+    AM_GNU_GETTEXT_VERSION([0.21])\
+    AM_GNU_GETTEXT([external])' configure.ac
+  '';
+
+  preConfigure = ''
+    intltoolize -f
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    intltool
+    pandoc
+    pkg-config
+    wrapGAppsHook3
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    libsoup_3
+    systemd
+  ];
+
+  dependencies = with python3Packages; [
+    dbus-python
+    pygobject3
+    pyxdg
+    simplejson
+    six
+  ];
+
+  configureFlags = [
+    "--sysconfdir=/etc"
+    "--with-systemduserunitdir=$(out)/share/systemd/user"
+    "--with-systemduserpresetdir=$(out)/etc/systemd/user"
+  ];
+
+  meta = {
+    description = "MPRIS 2 remote control for Lyrion Music Server (Squeezebox)";
+    homepage = "https://github.com/mavit/slimpris2";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "slimpris2";
+    maintainers = with lib.maintainers; [ ser ];
+    platforms = lib.platforms.linux;
+  };
+}
