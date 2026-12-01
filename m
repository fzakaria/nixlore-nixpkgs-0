From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] setroubleshoot: init at 3.3.37
Date: Tue, 01 Dec 2026 15:21:51 +0000
Message-ID: <596147.patch.0e5dcbe133fb@nixpkgs.nixlore.dev>
In-Reply-To: <596147@nixpkgs.nixlore.dev>
References: <596147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596147/commits/0e5dcbe133fb92d78675875c3fc75cea6f9cb813
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: omp / DeepSeek V4.1 Flash 1017
---
 pkgs/by-name/se/setroubleshoot/package.nix | 252 +++++++++++++++++++++
 1 file changed, 252 insertions(+)
 create mode 100644 pkgs/by-name/se/setroubleshoot/package.nix

diff --git a/pkgs/by-name/se/setroubleshoot/package.nix b/pkgs/by-name/se/setroubleshoot/package.nix
new file mode 100644
index 000000000000..83c82119f72a
--- /dev/null
+++ b/pkgs/by-name/se/setroubleshoot/package.nix
@@ -0,0 +1,252 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+  intltool,
+  gettext,
+  python3,
+  python3Packages,
+  at-spi2-core,
+  audit,
+  cairo,
+  dbus,
+  glib,
+  gdk-pixbuf,
+  harfbuzz,
+  gtk3,
+  gnome-packagekit,
+  libcap_ng,
+  libnotify,
+  libselinux,
+  libsepol,
+  libsemanage,
+  pango,
+  psmisc,
+  xdg-utils,
+  wrapGAppsHook3,
+  selinux-python,
+  setools,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "setroubleshoot";
+  version = "3.3.37";
+
+  src = fetchFromGitLab {
+    owner = "setroubleshoot";
+    repo = "setroubleshoot";
+    tag = finalAttrs.version;
+    hash = "sha256-fYXRiIO1RK4tD0hICT+AHsQJh08ZW+KbyyA+Rspfv4g=";
+  };
+
+  # Security fixes backported from Fedora's 3.3.37-7 package.
+  patches = [
+    (fetchpatch {
+      name = "0002-Limit-RPC-request-size.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0002-Limit-RPC-request-size-in-RequestReceiver-to-prevent.patch";
+      stripLen = 1;
+      hash = "sha256-2000qE6etJgut/AX21gMqHsrGAGcYIAU7wvTpJdWnCE=";
+    })
+    (fetchpatch {
+      name = "0003-Restrict-RPC-dispatch.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0003-Restrict-RPC-dispatch-to-registered-methods-only.patch";
+      stripLen = 1;
+      hash = "sha256-tp4ThHnHgda6YOv6KyU2FVK8LhMe9kREYr6tIurvZME=";
+    })
+    (fetchpatch {
+      name = "0004-Reject-logon-without-peer-credentials.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0004-Reject-logon-when-peer-credentials-are-unavailable.patch";
+      stripLen = 1;
+      hash = "sha256-zZc35p0pfnYP6CVqOPFhyJC55KlNVPHPvzCT9CZEPc0=";
+    })
+    (fetchpatch {
+      name = "0005-Fix-port-handling.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0005-Fix-port-handling.patch";
+      stripLen = 1;
+      hash = "sha256-fVdZE9QtfwLqrhOFE7nfoO7d466kKuOOn1lY/Zy4TPQ=";
+    })
+    (fetchpatch {
+      name = "0006-Require-root-to-delete-alerts.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0006-Require-root-to-delete-alerts-via-D-Bus.patch";
+      stripLen = 1;
+      hash = "sha256-D5qm//IQ03dK5yHxS2PwAWoUz4Mpw4jWDiBwD9wmeUU=";
+    })
+    (fetchpatch {
+      name = "0007-Protect-against-socket-blocking.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0007-Protect-against-malicious-socket-blocking.patch";
+      stripLen = 1;
+      hash = "sha256-MS+Bu1H5AFDbg/gCgxaDNmNSJJ3Y/ASlCcN+0rJ226U=";
+    })
+    (fetchpatch {
+      name = "0008-Require-privileged-access-to-email-recipients.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0008-Require-privileged-access-to-change-email-alert-reci.patch";
+      stripLen = 1;
+      hash = "sha256-99FEb9j64bUufqAgdxrSNpVZsm49wXGUtZjhRe88vnc=";
+    })
+    (fetchpatch {
+      name = "0009-Use-default-module-store-path.patch";
+      url = "https://src.fedoraproject.org/rpms/setroubleshoot/raw/rawhide/f/0009-Use-default-module-store-path-when-searching-for-pac.patch";
+      stripLen = 1;
+      hash = "sha256-/d3Y7w6l2nzaKX0QTuQF/l6LvkZjyrW5JFlf3NP2KTI=";
+    })
+  ];
+
+  patchFlags = [ "-p0" ];
+
+  strictDeps = true;
+
+  dontWrapGApps = true;
+
+  env.GI_TYPELIB_PATH = lib.makeSearchPathOutput "out" "lib/girepository-1.0" [
+    gdk-pixbuf
+    at-spi2-core
+    cairo
+    harfbuzz
+    pango
+    glib
+    gtk3
+    libnotify
+  ];
+
+  autoreconfFlags = [
+    "--install"
+    "--force"
+    "--verbose"
+    "-I"
+    "."
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    intltool
+    gettext
+    python3
+    python3Packages.wrapPython
+    wrapGAppsHook3
+    xdg-utils
+  ];
+
+  buildInputs = [
+    audit
+    gdk-pixbuf
+    dbus
+    glib
+    at-spi2-core
+    cairo
+    gnome-packagekit
+    psmisc
+    harfbuzz
+    pango
+    gtk3
+    libcap_ng
+    libnotify
+    libselinux
+    libsepol
+    python3Packages.audit.out
+    python3Packages.dasbus
+    python3Packages.dbus-python
+    python3Packages.libselinux
+    python3Packages.pip
+    python3Packages.pygobject3
+    python3Packages.setuptools
+    python3Packages.systemd-python
+    python3Packages.wheel
+  ];
+
+  pythonPath = [
+    python3Packages.audit.out
+    python3Packages.dasbus
+    python3Packages.dbus-python
+    python3Packages.libselinux
+    python3Packages.pygobject3
+    python3Packages.systemd-python
+    selinux-python
+    libsemanage.py
+    setools
+  ];
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--with-auditpluginsdir=${placeholder "out"}/etc/audit/plugins.d"
+  ];
+
+  makeFlags = [
+    "PREFIX=$(out)"
+    "DESTDIR=/"
+    "PYTHON=${python3.interpreter}"
+  ];
+
+  postPatch = ''
+    substituteInPlace src/Makefile.am \
+      --replace-fail '$(PYTHON) -m pip install' '$(PYTHON) -m pip install --no-build-isolation --no-index'
+
+    substituteInPlace src/sedispatch.conf \
+      --replace-fail "/usr/sbin/sedispatch" '${placeholder "out"}/bin/sedispatch'
+
+    substituteInPlace src/config.py.in \
+      --replace-fail "'/usr/share/locale'" "'${placeholder "out"}/share/locale'"
+
+    substituteInPlace \
+      org.fedoraproject.SetroubleshootFixit.service \
+      org.fedoraproject.SetroubleshootPrivileged.service \
+      --replace-fail "/usr/share/setroubleshoot" '${placeholder "out"}/share/setroubleshoot'
+
+    substituteInPlace \
+      org.fedoraproject.sealert.service \
+      setroubleshoot.desktop.in \
+      sealertauto.desktop \
+      --replace-fail "/usr/bin" '${placeholder "out"}/bin'
+
+    substituteInPlace setroubleshootd.service \
+      --replace-fail "/usr/sbin" '${placeholder "out"}/bin'
+
+    substituteInPlace src/setroubleshoot/browser.py \
+      --replace-fail "/usr/share/setroubleshoot/gui/" '${placeholder "out"}/share/setroubleshoot/gui/' \
+      --replace-fail "/usr/bin/seapplet" '${placeholder "out"}/bin/seapplet' \
+      --replace-fail "/usr/bin/killall" '${psmisc}/bin/killall' \
+      --replace-fail "/usr/bin/xdg-email" '${xdg-utils}/bin/xdg-email' \
+      --replace-fail "/usr/bin/gpk-update-viewer" '${gnome-packagekit}/bin/gpk-update-viewer' \
+      --replace-fail "/etc/xdg/autostart/sealertauto.desktop" '${placeholder "out"}/etc/xdg/autostart/sealertauto.desktop'
+
+    substituteInPlace src/setroubleshoot/signature.py \
+      --replace-fail '"/usr/bin/audit2allow"' '"${selinux-python}/bin/audit2allow"' \
+      --replace-fail 'os.path.exist(' 'os.path.exists('
+
+    substituteInPlace src/setroubleshoot/Plugin.py \
+      --replace-fail '"/usr/share/man/man8/' '"${placeholder "out"}/share/man/man8/'
+  '';
+
+  preInstall = ''
+    export PIP_NO_INDEX=1
+    export PIP_DISABLE_PIP_VERSION_CHECK=1
+  '';
+
+  postInstall = ''
+    install -Dm644 /dev/stdin $out/lib/tmpfiles.d/setroubleshoot.conf <<'EOF'
+    d /run/setroubleshoot 0711 setroubleshoot setroubleshoot -
+    d /var/lib/setroubleshoot 0700 setroubleshoot setroubleshoot -
+    EOF
+
+    install -Dm644 /dev/stdin $out/lib/sysusers.d/setroubleshoot.conf <<'EOF'
+    u setroubleshoot - "SELinux troubleshoot server" /var/lib/setroubleshoot
+    EOF
+  '';
+
+  postFixup = ''
+    makeWrapperArgs=("''${gappsWrapperArgs[@]}")
+    wrapPythonPrograms
+  '';
+
+  meta = {
+    mainProgram = "sealert";
+    description = "SELinux troubleshooting tools to help diagnose SELinux problems";
+    homepage = "https://gitlab.com/setroubleshoot/setroubleshoot";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    inherit (libsepol.meta) maintainers;
+  };
+})
