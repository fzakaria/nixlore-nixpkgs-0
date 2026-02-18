From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] mautrix-telegram: refactor and move top pkgs/by-name, stop recursing into it
Date: Wed, 18 Feb 2026 23:03:40 +0000
Message-ID: <491903.patch.5e6ca5f559bf@nixpkgs.nixlore.dev>
In-Reply-To: <491903@nixpkgs.nixlore.dev>
References: <491903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491903/commits/5e6ca5f559bfe59d6412b3e60c374f0adcf561a8
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is a derivation, why were we recursing into it?
---
 .../0001-Re-add-entrypoint.patch              | 27 ++++++
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 93 +++++++++++++++++++
 .../0001-Re-add-entrypoint.patch              | 27 ------
 pkgs/servers/mautrix-telegram/default.nix     | 93 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 120 insertions(+), 122 deletions(-)
 create mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
 create mode 100644 pkgs/by-name/ma/mautrix-telegram/package.nix
 delete mode 100644 pkgs/servers/mautrix-telegram/0001-Re-add-entrypoint.patch
 delete mode 100644 pkgs/servers/mautrix-telegram/default.nix

diff --git a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
new file mode 100644
index 000000000000..a1a732bbbeab
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
@@ -0,0 +1,27 @@
+From f4a612e1c8501d2a1683003bb121daa6d46155ca Mon Sep 17 00:00:00 2001
+From: Maximilian Bosch <maximilian@mbosch.me>
+Date: Sun, 29 Nov 2020 20:45:16 +0100
+Subject: [PATCH 1/2] Re-add entrypoint
+
+---
+ setup.py | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/setup.py b/setup.py
+index ea001e5..e1ca536 100644
+--- a/setup.py
++++ b/setup.py
+@@ -54,6 +54,12 @@ setuptools.setup(
+     extras_require=extras_require,
+     python_requires="~=3.7",
+
++    entry_points={
++        'console_scripts': [
++            'mautrix-telegram=mautrix_telegram.__main__:main'
++        ]
++    },
++
+     classifiers=[
+         "Development Status :: 4 - Beta",
+         "License :: OSI Approved :: GNU Affero General Public License v3 or later (AGPLv3+)",
+
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
new file mode 100644
index 000000000000..6a5664a311b3
--- /dev/null
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+  fetchFromGitHub,
+  withE2BE ? true,
+}:
+
+let
+  python = python3.override {
+    self = python;
+    packageOverrides = self: super: {
+      tulir-telethon = self.telethon.overridePythonAttrs (oldAttrs: rec {
+        version = "1.99.0a6";
+        pname = "tulir_telethon";
+        src = fetchPypi {
+          inherit pname version;
+          hash = "sha256-ewqc6s5xXquZJTZVBsFmHeamBLDw6PnTSNcmTNKD0sk=";
+        };
+        patches = [ ];
+        doCheck = false;
+      });
+    };
+  };
+in
+python.pkgs.buildPythonPackage (finalAttrs: {
+  pname = "mautrix-telegram";
+  version = "0.15.3";
+
+  src = fetchFromGitHub {
+    owner = "mautrix";
+    repo = "telegram";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+  };
+
+  format = "setuptools";
+
+  patches = [ ./0001-Re-add-entrypoint.patch ];
+
+  propagatedBuildInputs =
+    with python.pkgs;
+    (
+      [
+        ruamel-yaml
+        python-magic
+        commonmark
+        aiohttp
+        yarl
+        (mautrix.override { withOlm = withE2BE; })
+        tulir-telethon
+        asyncpg
+        mako
+        setuptools
+        # speedups
+        cryptg
+        aiodns
+        brotli
+        # qr_login
+        pillow
+        qrcode
+        # formattednumbers
+        phonenumbers
+        # metrics
+        prometheus-client
+        # sqlite
+        aiosqlite
+        # proxy support
+        pysocks
+      ]
+      ++ lib.optionals withE2BE [
+        # e2be
+        python-olm
+        pycryptodome
+        unpaddedbase64
+      ]
+    );
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/mautrix/telegram";
+    description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
+    license = lib.licenses.agpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      nyanloutre
+      nickcao
+    ];
+    mainProgram = "mautrix-telegram";
+  };
+})
diff --git a/pkgs/servers/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/servers/mautrix-telegram/0001-Re-add-entrypoint.patch
deleted file mode 100644
index a1a732bbbeab..000000000000
--- a/pkgs/servers/mautrix-telegram/0001-Re-add-entrypoint.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From f4a612e1c8501d2a1683003bb121daa6d46155ca Mon Sep 17 00:00:00 2001
-From: Maximilian Bosch <maximilian@mbosch.me>
-Date: Sun, 29 Nov 2020 20:45:16 +0100
-Subject: [PATCH 1/2] Re-add entrypoint
-
----
- setup.py | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/setup.py b/setup.py
-index ea001e5..e1ca536 100644
---- a/setup.py
-+++ b/setup.py
-@@ -54,6 +54,12 @@ setuptools.setup(
-     extras_require=extras_require,
-     python_requires="~=3.7",
-
-+    entry_points={
-+        'console_scripts': [
-+            'mautrix-telegram=mautrix_telegram.__main__:main'
-+        ]
-+    },
-+
-     classifiers=[
-         "Development Status :: 4 - Beta",
-         "License :: OSI Approved :: GNU Affero General Public License v3 or later (AGPLv3+)",
-
diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
deleted file mode 100644
index 4528136f0fc0..000000000000
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  lib,
-  python3,
-  fetchPypi,
-  fetchFromGitHub,
-  withE2BE ? true,
-}:
-
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: {
-      tulir-telethon = self.telethon.overridePythonAttrs (oldAttrs: rec {
-        version = "1.99.0a6";
-        pname = "tulir_telethon";
-        src = fetchPypi {
-          inherit pname version;
-          hash = "sha256-ewqc6s5xXquZJTZVBsFmHeamBLDw6PnTSNcmTNKD0sk=";
-        };
-        patches = [ ];
-        doCheck = false;
-      });
-    };
-  };
-in
-python.pkgs.buildPythonPackage rec {
-  pname = "mautrix-telegram";
-  version = "0.15.3";
-
-  src = fetchFromGitHub {
-    owner = "mautrix";
-    repo = "telegram";
-    tag = "v${version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
-  };
-
-  format = "setuptools";
-
-  patches = [ ./0001-Re-add-entrypoint.patch ];
-
-  propagatedBuildInputs =
-    with python.pkgs;
-    (
-      [
-        ruamel-yaml
-        python-magic
-        commonmark
-        aiohttp
-        yarl
-        (mautrix.override { withOlm = withE2BE; })
-        tulir-telethon
-        asyncpg
-        mako
-        setuptools
-        # speedups
-        cryptg
-        aiodns
-        brotli
-        # qr_login
-        pillow
-        qrcode
-        # formattednumbers
-        phonenumbers
-        # metrics
-        prometheus-client
-        # sqlite
-        aiosqlite
-        # proxy support
-        pysocks
-      ]
-      ++ lib.optionals withE2BE [
-        # e2be
-        python-olm
-        pycryptodome
-        unpaddedbase64
-      ]
-    );
-
-  # has no tests
-  doCheck = false;
-
-  meta = {
-    homepage = "https://github.com/mautrix/telegram";
-    description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
-    license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      nyanloutre
-      nickcao
-    ];
-    mainProgram = "mautrix-telegram";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f068d567057..7fa9facc09ae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2766,8 +2766,6 @@ with pkgs;
 
   maubot = with python3Packages; toPythonApplication maubot;
 
-  mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
-
   m2r = with python3Packages; toPythonApplication m2r;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
