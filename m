From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tooi: init at 0.24.0
Date: Wed, 29 Apr 2026 21:30:23 +0000
Message-ID: <514866.patch.d3bb3312e346@nixpkgs.nixlore.dev>
In-Reply-To: <514866@nixpkgs.nixlore.dev>
References: <514866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514866/commits/d3bb3312e346f134da27bb580d6ff7d701a64fef
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A text-based user interface for Mastodon, Pleroma and friends.
---
 pkgs/by-name/to/tooi/package.nix              | 55 +++++++++++++++++++
 .../textual-fspicker/default.nix              |  5 +-
 2 files changed, 59 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/to/tooi/package.nix

diff --git a/pkgs/by-name/to/tooi/package.nix b/pkgs/by-name/to/tooi/package.nix
new file mode 100644
index 000000000000..7ab0a2c22e13
--- /dev/null
+++ b/pkgs/by-name/to/tooi/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromCodeberg,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "tooi";
+  version = "0.24.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromCodeberg {
+    owner = "ihabunek";
+    repo = "tooi";
+    tag = finalAttrs.version;
+    hash = "sha256-+xNbOipfUVu4bqyCU+ECOBGZS5hsqQ/HmpNRZAjlJZg=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    aiodns
+    aiohttp
+    beautifulsoup4
+    certifi
+    click
+    html2text
+    markdown-it-py
+    platformdirs
+    pydantic
+    rich
+    textual
+    textual-fspicker
+    textual-image
+    tomlkit
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Text-based user interface for Mastodon, Pleroma and friends";
+    mainProgram = "tooi";
+    homepage = "https://codeberg.org/ihabunek/tooi";
+    changelog = "https://codeberg.org/ihabunek/tooi/src/tag/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      kybe236
+    ];
+  };
+})
diff --git a/pkgs/development/python-modules/textual-fspicker/default.nix b/pkgs/development/python-modules/textual-fspicker/default.nix
index cefd8afc4060..9051af124d74 100644
--- a/pkgs/development/python-modules/textual-fspicker/default.nix
+++ b/pkgs/development/python-modules/textual-fspicker/default.nix
@@ -24,10 +24,13 @@ buildPythonPackage (finalAttrs: {
     textual
   ];
 
+  # has no tests
+  doCheck = false;
+
   pythonImportsCheck = [ "textual_fspicker" ];
 
   meta = {
-    description = "A Textual widget library for picking things in the filesystem";
+    description = "Textual widget library for picking things in the filesystem";
     homepage = "https://github.com/davep/textual-fspicker";
     changelog = "https://github.com/davep/textual-fspicker/blob/v${finalAttrs.version}/ChangeLog.md";
     license = lib.licenses.mit;
