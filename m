From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pyload-ng: drop
Date: Sat, 21 Mar 2026 21:10:39 +0000
Message-ID: <502033.patch.8d8866eae2cf@nixpkgs.nixlore.dev>
In-Reply-To: <502033@nixpkgs.nixlore.dev>
References: <502033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502033/commits/8d8866eae2cf49928d00656874c6dc542554c606
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current version has vulnerabilities [1] and updating would require
packaging new dependencies for which no willing maintainer was found.

[1] https://github.com/NixOS/nixpkgs/issues/497793
---
 .../pyload-ng/declarative-default-user.patch  | 15 ----
 .../py/pyload-ng/declarative-env-config.patch | 18 -----
 pkgs/by-name/py/pyload-ng/package.nix         | 72 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/py/pyload-ng/declarative-default-user.patch
 delete mode 100644 pkgs/by-name/py/pyload-ng/declarative-env-config.patch
 delete mode 100644 pkgs/by-name/py/pyload-ng/package.nix

diff --git a/pkgs/by-name/py/pyload-ng/declarative-default-user.patch b/pkgs/by-name/py/pyload-ng/declarative-default-user.patch
deleted file mode 100644
index 3c3e6f4ba724..000000000000
--- a/pkgs/by-name/py/pyload-ng/declarative-default-user.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/pyload/core/__init__.py b/src/pyload/core/__init__.py
-index 4324fc700..f7fcd66ec 100644
---- a/src/pyload/core/__init__.py
-+++ b/src/pyload/core/__init__.py
-@@ -46,8 +46,8 @@ class Exit(Exception):
- #  improve external scripts
- class Core:
-     LOCALE_DOMAIN = APPID
--    DEFAULT_USERNAME = APPID
--    DEFAULT_PASSWORD = APPID
-+    DEFAULT_USERNAME = os.getenv("PYLOAD_DEFAULT_USERNAME", APPID)
-+    DEFAULT_PASSWORD = os.getenv("PYLOAD_DEFAULT_PASSWORD", APPID)
-     DEFAULT_DATADIR = os.path.join(
-         os.getenv("APPDATA") or USERHOMEDIR, "pyLoad" if os.name == "nt" else ".pyload"
-     )
diff --git a/pkgs/by-name/py/pyload-ng/declarative-env-config.patch b/pkgs/by-name/py/pyload-ng/declarative-env-config.patch
deleted file mode 100644
index 42f89ee485cb..000000000000
--- a/pkgs/by-name/py/pyload-ng/declarative-env-config.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/src/pyload/core/__init__.py b/src/pyload/core/__init__.py
-index 4324fc700..5d915a85e 100644
---- a/src/pyload/core/__init__.py
-+++ b/src/pyload/core/__init__.py
-@@ -128,6 +128,13 @@ class Core:
-         else:
-             self._debug = max(0, int(debug))
-
-+        # Allow setting any option declaratively, for the NixOS module
-+        for env, value in os.environ.items():
-+            if not env.startswith("PYLOAD__"):
-+                continue
-+            section, opt = env.removeprefix("PYLOAD__").lower().split("__")
-+            self.config.set(section, opt, value)
-+
-         # If no argument set, read storage dir from config file,
-         # otherwise save setting to config dir
-         if storagedir is None:
diff --git a/pkgs/by-name/py/pyload-ng/package.nix b/pkgs/by-name/py/pyload-ng/package.nix
deleted file mode 100644
index e28840eb72ea..000000000000
--- a/pkgs/by-name/py/pyload-ng/package.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  fetchPypi,
-  nixosTests,
-  python3,
-}:
-
-python3.pkgs.buildPythonApplication (finalAttrs: {
-  version = "0.5.0b3.dev88";
-  pname = "pyload-ng";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit (finalAttrs) version;
-    # The uploaded tarball uses an underscore in recent releases
-    pname = "pyload_ng";
-    hash = "sha256-6YVYXiYxUkpQmDG/aGEgBlJy2oUGCNDkIsUt0TRcaro=";
-  };
-
-  patches = [
-    # Makes it possible to change the default username/password in the module
-    ./declarative-default-user.patch
-    # Makes it possible to change the configuration through environment variables
-    # in the NixOS module (aimed mostly at listen address/port)
-    ./declarative-env-config.patch
-  ];
-
-  postPatch = ''
-    # relax version bounds
-    sed -i -E 's/([A-z0-9]*)~=[^;]*(.*)/\1\2/' setup.cfg
-  '';
-
-  dependencies = with python3.pkgs; [
-    bitmath
-    certifi
-    cheroot
-    cryptography
-    dukpy
-    filetype
-    flask
-    flask-babel
-    flask-caching
-    flask-compress
-    flask-session
-    flask-themes2
-    pycurl
-    semver
-    setuptools
-  ];
-
-  optional-dependencies = {
-    plugins = with python3.pkgs; [
-      beautifulsoup4 # for some plugins
-      colorlog # colorful console logging
-      pillow # for some CAPTCHA plugin
-      send2trash # send some files to trash instead of deleting them
-      slixmpp # XMPP plugin
-    ];
-  };
-
-  passthru.tests = {
-    inherit (nixosTests) pyload;
-  };
-
-  meta = {
-    description = "Free and open-source download manager with support for 1-click-hosting sites";
-    homepage = "https://github.com/pyload/pyload";
-    license = lib.licenses.agpl3Plus;
-    maintainers = with lib.maintainers; [ ruby0b ];
-    mainProgram = "pyload";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5d7c4e3a9a41..b387951f3e30 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1660,6 +1660,7 @@ mapAliases {
   purple-vk-plugin = throw "'purple-vk-plugin' has been removed as upstream repository was deleted and no active forks are found."; # Added 2025-09-17
   purple-xmpp-http-upload = throw "'purple-xmpp-http-upload' has been renamed to/replaced by 'pidginPackages.purple-xmpp-http-upload'"; # Converted to throw 2025-10-27
   pyCA = warnAlias "'pyCA' was renamed to 'pyca'" pyca; # Added 2026-02-12
+  pyload-ng = throw "'pyload-ng' has been removed due to vulnerabilities and being unmaintained"; # Added 2026-03-21
   pyo3-pack = throw "'pyo3-pack' has been renamed to/replaced by 'maturin'"; # Converted to throw 2025-10-27
   pypolicyd-spf = throw "'pypolicyd-spf' has been renamed to/replaced by 'spf-engine'"; # Converted to throw 2025-10-27
   python3Full = throw "python3Full has been removed. Bluetooth support is now enabled by default. The tkinter package is available within the package set."; # Added 2025-08-30
