From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] python314Packages.aiovban-pyaudio: init at 1.1.0
Date: Mon, 29 Jun 2026 15:38:28 +0000
Message-ID: <536704.patch.d155d8ea719f@nixpkgs.nixlore.dev>
In-Reply-To: <536704@nixpkgs.nixlore.dev>
References: <536704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536704/commits/d155d8ea719f2023d4efd072f3286a7457ba4b1f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aiovban-pyaudio/default.nix               | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiovban-pyaudio/default.nix

diff --git a/pkgs/development/python-modules/aiovban-pyaudio/default.nix b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
new file mode 100644
index 000000000000..d4d74d872661
--- /dev/null
+++ b/pkgs/development/python-modules/aiovban-pyaudio/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  setproctitle,
+  uvloop,
+  aiovban,
+  buildPythonPackage,
+  pyaudio,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aiovban-pyaudio";
+  inherit (aiovban) version pyproject src;
+
+  sourceRoot = "${aiovban.src.name}/aiovban_pyaudio";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiovban
+    pyaudio
+  ];
+
+  pythonImportsCheck = [
+    "aiovban_pyaudio"
+  ];
+
+  optional-dependencies = {
+    cli = [
+      setproctitle
+      uvloop
+    ];
+  };
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/wmbest2/aiovban/releases/tag/${finalAttrs.src.tag}";
+    description = "PyAudio wrapper for aiovban";
+    homepage = "https://github.com/wmbest2/aiovban/tree/main/aiovban_pyaudio";
+    license = lib.licenses.mit;
+    inherit (aiovban.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cdbd50d537e5..5be68bdc26a1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1855,6 +1855,8 @@ with pkgs;
 
   cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
 
+  aiovban-pyaudio = python3Packages.toPythonApplication python3Packages.aiovban-pyaudio;
+
   clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
 
   cmdpack = callPackages ../tools/misc/cmdpack { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 30560967024b..d03e71bd3826 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -578,6 +578,8 @@ self: super: with self; {
 
   aiovban = callPackage ../development/python-modules/aiovban { };
 
+  aiovban-pyaudio = callPackage ../development/python-modules/aiovban-pyaudio { };
+
   aiovlc = callPackage ../development/python-modules/aiovlc { };
 
   aiovodafone = callPackage ../development/python-modules/aiovodafone { };
