From: "SchweGELBin" <schwegelbin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: 0.15.3 -> 26.04
Date: Thu, 16 Apr 2026 19:06:18 +0000
Message-ID: <510689.patch.2f57be5ed564@nixpkgs.nixlore.dev>
In-Reply-To: <510689@nixpkgs.nixlore.dev>
References: <510689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510689/commits/2f57be5ed56428996aef754b8d790089899d8eb0
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Re-add-entrypoint.patch              | 27 ------
 pkgs/by-name/ma/mautrix-telegram/package.nix  | 94 +++++--------------
 2 files changed, 26 insertions(+), 95 deletions(-)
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
index 4a80fc9c9b36..0668fadc3c93 100644
--- a/pkgs/by-name/ma/mautrix-telegram/package.nix
+++ b/pkgs/by-name/ma/mautrix-telegram/package.nix
@@ -1,96 +1,54 @@
 {
   lib,
-  fetchPypi,
+  nix-update-script,
+  buildGoModule,
   fetchFromGitHub,
-  python3,
-
-  withE2BE ? true,
+  olm,
+  # This option enables the use of an experimental pure-Go implementation of
+  # the Olm protocol instead of libolm for end-to-end encryption. Using goolm
+  # is not recommended by the mautrix developers, but they are interested in
+  # people trying it out in non-production-critical environments and reporting
+  # any issues they run into.
+  withGoolm ? false,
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
+buildGoModule rec {
   pname = "mautrix-telegram";
-  version = "0.15.3";
-  pyproject = true;
+  version = "26.04";
+  tag = "v0.2604.0";
 
   src = fetchFromGitHub {
     owner = "mautrix";
     repo = "telegram";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-w3BqWyAJV/lZPoOFDzxhootpw451lYruwM9efwS6cEc=";
+    inherit tag;
+    hash = "sha256-i/eIvsqLAst9nuhZL4a+SlMcqtwy8c0iWHwe+5dYVlI=";
   };
 
-  build-system = with python3.pkgs; [ setuptools ];
+  buildInputs = lib.optional (!withGoolm) olm;
+  tags = lib.optional withGoolm "goolm";
 
-  patches = [ ./0001-Re-add-entrypoint.patch ];
+  vendorHash = "sha256-mQ6zvEK6YcR71zLGD1n9xZzXqiXtKIs43rxeP278Ln0=";
 
-  pythonRelaxDeps = [
-    "mautrix"
-    "ruamel.yaml"
+  ldflags = [
+    "-s"
+    "-w"
+    "-X"
+    "main.Tag=${tag}"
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
+  passthru.updateScript = nix-update-script { };
 
-  # has no tests
+  # Some tests were failing, should be enabled in the future
   doCheck = false;
 
   meta = {
     homepage = "https://github.com/mautrix/telegram";
-    description = "Matrix-Telegram hybrid puppeting/relaybot bridge";
+    description = "Matrix-Telegram puppeting bridge";
     license = lib.licenses.agpl3Plus;
-    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       nyanloutre
       nickcao
     ];
     mainProgram = "mautrix-telegram";
   };
-})
+}
