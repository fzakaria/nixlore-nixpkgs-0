From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] mautrix-telegram: 0.15.3 -> 26.11
Date: Sun, 01 Nov 2026 14:10:06 +0000
Message-ID: <581772.patch.39ede4b49d7f@nixpkgs.nixlore.dev>
In-Reply-To: <581772@nixpkgs.nixlore.dev>
References: <581772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581772/commits/39ede4b49d7ff07ff625d15293fd84a4cacda694
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261101141006._qsZAjzEAqBHZ6h29l8sqJA8yJdoByYg4rlh8LaE0aY@z>

(Almost stolen from 017ac895a3eb955591a6e9fe30a5ad73c062fd91)

Co-authored-by: eymeric <hatchchien@protonmail.com>
---
 doc/release-notes/rl-2705.section.md          |   8 ++
 .../0001-Re-add-entrypoint.patch              |  27 -----
 .../0002-use-importlib-resources.patch        |  36 ------
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 114 ++++--------------
 4 files changed, 34 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 1398cd082f29..a643f4ca4701 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -24,6 +24,14 @@
 
 - `rauthy` has been updated from 0.37 to 0.38, which contains breaking changes. See the [upstream changelog](https://github.com/sebadob/rauthy/releases/tag/v0.38.0) for more details.
 
+- `mautrix-telegram` 26.11 replaces the Python bridge (0.15.3) with the Go rewrite.
+  To keep an existing bridge, stop the Python bridge and back up its database, configuration, and appservice registration.
+  Run an intermediate Go release ([26.09](https://github.com/mautrix/telegram/releases/tag/v0.2609.0), for example) against the existing database to migrate it. Check the migrated configuration and verify the bridge works before upgrading to 26.11.
+  Do not point 26.11 directly at the Python database: [upstream removed the migration in 26.10](https://github.com/mautrix/telegram/releases/tag/v0.2610.0).
+  Migrating the bridge database does not delete messages from Telegram or from existing Matrix rooms. For a Telegram group that is not a supergroup, only one bridged user keeps the original portal room; other users get new rooms that do not inherit the original room history.
+  Starting with an empty bridge database instead loses the links between existing Matrix rooms and Telegram chats.
+  The old relaybot is not migrated. See the [upstream migration notes](https://github.com/mautrix/telegram/releases/tag/v0.2604.0) for relay setup and changes to group portals and management rooms.
+
 - `secretive` has been updated from 3.0.4 to 4.0.0, which requires macOS 15 or later. See the [upstream release notes](https://github.com/maxgoedjen/secretive/releases/tag/v4.0.0).
 
 - The `velero` 1.19.0 server skips existing Restic backups during sync and can no longer restore them.
diff --git a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch b/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
deleted file mode 100644
index a1a732bbbeab..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch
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
diff --git a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch b/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
deleted file mode 100644
index bcacda11ca52..000000000000
--- a/pkgs/by-name/ma/mautrix-telegram/0002-use-importlib-resources.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git a/mautrix_telegram/web/public/__init__.py b/mautrix_telegram/web/public/__init__.py
-index cde3735..d911779 100644
---- a/mautrix_telegram/web/public/__init__.py
-+++ b/mautrix_telegram/web/public/__init__.py
-@@ -23,7 +23,7 @@ import time
- 
- from aiohttp import web
- from mako.template import Template
--import pkg_resources
-+from importlib.resources import files
- 
- from mautrix.types import UserID
- from mautrix.util.signed_token import sign_token, verify_token
-@@ -45,11 +45,11 @@ class PublicBridgeWebsite(AuthAPI):
-         self.secret_key = "".join(random.choices(string.ascii_lowercase + string.digits, k=64))
- 
-         self.login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/login.html.mako").read_bytes()
-         )
- 
-         self.mx_login = Template(
--            pkg_resources.resource_string("mautrix_telegram", "web/public/matrix-login.html.mako")
-+            files("mautrix_telegram").joinpath("web/public/matrix-login.html.mako").read_bytes()
-         )
- 
-         self.app = web.Application(loop=loop)
-@@ -58,7 +58,7 @@ class PublicBridgeWebsite(AuthAPI):
-         self.app.router.add_route("GET", "/matrix-login", self.get_matrix_login)
-         self.app.router.add_route("POST", "/matrix-login", self.post_matrix_login)
-         self.app.router.add_static(
--            "/", pkg_resources.resource_filename("mautrix_telegram", "web/public/")
-+            "/", str(files("mautrix_telegram").joinpath("web/public/"))
-         )
- 
-     def make_token(self, mxid: str, endpoint: str = "/login", expires_in: int = 900) -> str:
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 2f6546a74b33..6549eae58640 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,115 +1,53 @@
 {
   lib,
-  fetchPypi,
+  stdenv,
+  nix-update-script,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-  openssl,
-
-  withE2BE ? true,
+  olm,
+  withGoolm ? false,
 }:
 
-let
-  # tulir-telethon is a fork of telethon used only by mautrix-telegram. It is
-  # built standalone rather than via telethon.overrideAttrs so it does not
-  # inherit telethon's `disabled = pythonAtLeast "3.14"` (which exists only
-  # because telethon's *tests* fail on 3.14). This fork skips the test suite.
-  #
-  # Kept as a local let binding rather than a top-level package: the upstream
-  # Python version is EOL (being rewritten in Go), so splitting it out would
-  # only add maintenance surface for code that will soon be replaced.
-  tulir-telethon = python3.pkgs.buildPythonPackage {
-    pname = "tulir_telethon";
-    version = "1.99.0a6";
-    pyproject = true;
-    src = fetchFromGitHub {
-      owner = "tulir";
-      repo = "Telethon";
-      tag = "v1.99.0a6";
-      hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
-    };
-    postPatch = ''
-      substituteInPlace telethon/crypto/libssl.py --replace-fail \
-        "ctypes.util.find_library('ssl')" "'${lib.getLib openssl}/lib/libssl.so'"
-    '';
-    build-system = [
-      python3.pkgs.setuptools
-    ];
-    dependencies = with python3.pkgs; [
-      pyaes
-      rsa
-    ];
-    dontUsePytestCheck = true;
-  };
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "26.11";
+  tag = "v0.2611.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    inherit (finalAttrs) tag;
+    hash = "sha256-z3jfjQyh47scBjHNThLn5DluSSS4fT21NAibWyD5Iqc=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  vendorHash = "sha256-byvTXR7gy6b/TIVfJ8bwMC/D9vqn6iwjoxBE1gkBNBc=";
 
-  patches = [
-    ./0001-Re-add-entrypoint.patch
-    ./0002-use-importlib-resources.patch
+  ldflags = [
+    "-X"
+    "main.Tag=${finalAttrs.tag}"
   ];
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
-  ];
+  buildInputs = (lib.optional (!withGoolm) olm) ++ [ stdenv.cc.cc.lib ];
 
-  dependencies =
-    with python3.pkgs;
-    [
-      ruamel-yaml
-      python-magic
-      commonmark
-      aiohttp
-      yarl
-      (mautrix.override { withOlm = withE2BE; })
-      tulir-telethon
-      asyncpg
-      mako
-      setuptools
-      # speedups
-      cryptg
-      aiodns
-      brotli
-      # qr_login
-      pillow
-      qrcode
-      # formattednumbers
-      phonenumbers
-      # metrics
-      prometheus-client
-      # sqlite
-      aiosqlite
-      # proxy support
-      pysocks
-    ]
-    ++ lib.optionals withE2BE [
-      # e2be
-      python-olm
-      pycryptodome
-      unpaddedbase64
-    ];
-
-  # has no tests
   doCheck = false;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  tags = lib.optional withGoolm "goolm";
+
   meta = {
     homepage = "https://github.com/mautrix/telegram";
     description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
+      bartoostveen
+      eymeric
       nyanloutre
       nickcao
     ];
