From: "Kajus Naujokaitis" <kajusn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fingwit: init at 1.1.0
Date: Mon, 08 Jun 2026 14:12:14 +0000
Message-ID: <529539.patch.4d4b5c553e77@nixpkgs.nixlore.dev>
In-Reply-To: <529539@nixpkgs.nixlore.dev>
References: <529539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529539/commits/4d4b5c553e774204c7e27176292cc5e862f2d96c
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Kajus Naujokaitis <kajusn@gmail.com>
---
 ...1-check-all-pam-services-for-fprintd.patch | 39 +++++++++
 pkgs/by-name/fi/fingwit/package.nix           | 86 +++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/by-name/fi/fingwit/0001-check-all-pam-services-for-fprintd.patch
 create mode 100644 pkgs/by-name/fi/fingwit/package.nix

diff --git a/pkgs/by-name/fi/fingwit/0001-check-all-pam-services-for-fprintd.patch b/pkgs/by-name/fi/fingwit/0001-check-all-pam-services-for-fprintd.patch
new file mode 100644
index 000000000000..36dee0a03a5d
--- /dev/null
+++ b/pkgs/by-name/fi/fingwit/0001-check-all-pam-services-for-fprintd.patch
@@ -0,0 +1,39 @@
+From: Kajus Naujokaitis <kajusn@gmail.com>
+Date: Thu, 5 Jun 2026 00:00:00 +0000
+Subject: [PATCH] check all PAM service files for pam_fprintd.so
+
+/etc/pam.d/common-auth is a Debian convention. On other distributions
+(NixOS, Fedora, Arch, etc.) there is no common-auth; each PAM service
+has its own complete configuration. Scan all files under /etc/pam.d/
+instead so the check works generically.
+
+Also widen the search to pam_fprintd.so (the actual fingerprint module)
+in addition to pam_fingwit.so so that deployments which configure
+fprintd directly without pam_fingwit.so are still recognised.
+---
+ fingwit | 9 +++++++--
+ 1 file changed, 7 insertions(+), 4 deletions(-)
+
+diff --git a/fingwit b/fingwit
+index 1111111..2222222 100755
+--- a/fingwit
++++ b/fingwit
+@@ -384,11 +384,14 @@
+
+     def check_pam_fprintd_enabled(self):
+         try:
+-            with open('/etc/pam.d/common-auth', 'r') as f:
+-                content = f.read()
+-                if 'pam_fingwit.so' in content:
+-                    return True
++            for filename in os.listdir('/etc/pam.d'):
++                filepath = os.path.join('/etc/pam.d', filename)
++                if os.path.isfile(filepath):
++                    with open(filepath, 'r', errors='replace') as f:
++                        content = f.read()
++                        if 'pam_fprintd.so' in content or 'pam_fingwit.so' in content:
++                            return True
+         except Exception as e:
+             print(e)
+         return False
+
diff --git a/pkgs/by-name/fi/fingwit/package.nix b/pkgs/by-name/fi/fingwit/package.nix
new file mode 100644
index 000000000000..b400752708f6
--- /dev/null
+++ b/pkgs/by-name/fi/fingwit/package.nix
@@ -0,0 +1,86 @@
+{
+  fetchFromGitHub,
+  gettext,
+  glib,
+  gobject-introspection,
+  gtk3,
+  lib,
+  meson,
+  ninja,
+  pam,
+  pkg-config,
+  python3,
+  python3Packages,
+  wrapGAppsHook3,
+  xapp,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "fingwit";
+  version = "1.1.0";
+  format = "other";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "fingwit";
+    tag = finalAttrs.version;
+    hash = "sha256-Red32ZwX9JcEhbeRqg5zK/dsgdLobXU8QhCnLFhqH8o=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    wrapGAppsHook3
+    gobject-introspection
+    pkg-config
+  ];
+
+  buildInputs = [
+    gtk3
+    xapp
+    glib
+    pam
+  ];
+
+  dependencies = with python3Packages; [
+    pygobject3
+    setproctitle
+    python-pam
+  ];
+
+  patches = [ ./0001-check-all-pam-services-for-fprintd.patch ];
+
+  postPatch = ''
+    patchShebangs data/meson_install_schemas.py
+
+    substituteInPlace pam_fingwit.py \
+      --replace-fail "import PAM" "import pam" \
+      --replace-fail "PAM." "pam."
+
+    substituteInPlace pam_fingwit.c \
+      --replace-fail '"python3"' '"${lib.getExe python3}"'
+  '';
+
+  postInstall = ''
+    # Fix hard-coded non-FHS paths
+    substituteInPlace $out/bin/fingwit \
+      --replace-fail "/usr/share" "$out/share"
+
+    # Use standard freedesktop icon names
+    substituteInPlace $out/share/fingwit/fingwit.ui \
+      --replace-fail "xsi-fingerprint-symbolic" "auth-fingerprint-symbolic" \
+      --replace-fail "xsi-open-menu-symbolic" "open-menu-symbolic"
+    substituteInPlace $out/bin/fingwit \
+      --replace-fail "xsi-fingerprint-symbolic" "auth-fingerprint-symbolic"
+  '';
+
+  meta = {
+    description = "Fingerprint configuration tool (XApp)";
+    homepage = "https://github.com/xapp-project/fingwit";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    mainProgram = "fingwit";
+  };
+})
