From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mautrix-telegram: 0.15.3 -> 0.2604.0
Date: Wed, 03 Jun 2026 15:12:27 +0000
Message-ID: <527617.patch.43aad1b4c2f4@nixpkgs.nixlore.dev>
In-Reply-To: <527617@nixpkgs.nixlore.dev>
References: <527617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527617/commits/43aad1b4c2f45e70f22d795cf4720f39fd5e27db
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Re-add-entrypoint.patch              | 27 -------
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 79 ++++---------------
 2 files changed, 14 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/by-name/ma/mautrix-telegram/0001-Re-add-entrypoint.patch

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
diff --git a/pkgs/by-name/ma/mautrix-telegram/package.nix b/pkgs/by-name/ma/mautrix-telegram/package.nix
index 4a80fc9c9b36..9996cf8ca674 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,87 +1,36 @@
 {
   lib,
-  fetchPypi,
+  stdenv,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-
-  withE2BE ? true,
+  olm,
+  withGoOlm ? false,
 }:
 
-let
-  tulir-telethon = python3.pkgs.telethon.overrideAttrs (
-    finalAttrs: previousAttrs: {
-      version = "1.99.0a6";
-      pname = "tulir_telethon";
-      src = fetchFromGitHub {
-        owner = "tulir";
-        repo = "Telethon";
-        tag = "v${finalAttrs.version}";
-        hash = "sha256-ulnA+xKbZDOTzXYmF9oBWNBNhgxSiF+mKx1ijoCyo/w=";
-      };
-      dontUsePytestCheck = true;
-    }
-  );
-in
-python3.pkgs.buildPythonApplication (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "0.2604.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    hash = "sha256-i/eIvsqLAst9nuhZL4a+SlMcqtwy8c0iWHwe+5dYVlI=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
-
-  patches = [ ./0001-Re-add-entrypoint.patch ];
+  vendorHash = "sha256-mQ6zvEK6YcR71zLGD1n9xZzXqiXtKIs43rxeP278Ln0=";
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
+  ldflags = [
+    "-X"
+    "main.Tag=v${finalAttrs.version}"
   ];
 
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
+  buildInputs = (lib.optional (!withGoOlm) olm) ++ [ stdenv.cc.cc.lib ];
 
-  # has no tests
   doCheck = false;
 
+  tags = lib.optional withGoOlm "goolm";
+
   meta = {
     homepage = "https://github.com/mautrix/telegram";
     description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
