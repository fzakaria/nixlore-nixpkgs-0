From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ttconv, ttconv: init at 1.2.2
Date: Mon, 20 Jul 2026 23:07:46 +0000
Message-ID: <544004.patch.619132a43cd9@nixpkgs.nixlore.dev>
In-Reply-To: <544004@nixpkgs.nixlore.dev>
References: <544004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544004/commits/619132a43cd9dbb07555818932f8a27280497662
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package can be used as a library (https://github.com/sandflow/ttconv#library),
but it also contains an executable for standalone use.
---
 pkgs/by-name/tt/ttconv/package.nix            |  3 ++
 .../python-modules/ttconv/default.nix         | 48 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/tt/ttconv/package.nix
 create mode 100644 pkgs/development/python-modules/ttconv/default.nix

diff --git a/pkgs/by-name/tt/ttconv/package.nix b/pkgs/by-name/tt/ttconv/package.nix
new file mode 100644
index 000000000000..0c1fde3da2b5
--- /dev/null
+++ b/pkgs/by-name/tt/ttconv/package.nix
@@ -0,0 +1,3 @@
+{ python3Packages }:
+
+python3Packages.toPythonApplication python3Packages.ttconv
diff --git a/pkgs/development/python-modules/ttconv/default.nix b/pkgs/development/python-modules/ttconv/default.nix
new file mode 100644
index 000000000000..e0de4133406c
--- /dev/null
+++ b/pkgs/development/python-modules/ttconv/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "ttconv";
+  version = "1.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sandflow";
+    repo = "ttconv";
+    tag = finalAttrs.version;
+    hash = "sha256-2kBEkDX612+H6W0BdtlDScgsgXl/sHRi+jo1vDxTJ7k=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "ttconv" ];
+
+  # No version is embedded, but we still check if the executable can run
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    $out/bin/tt -h
+
+    runHook postInstallCheck
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Timed Text Conversion";
+    longDescription = ''
+      A library and command line application written in pure Python
+      for converting between timed text formats
+      used in the presentations of captions, subtitles, karaoke, etc.
+    '';
+    homepage = "https://github.com/sandflow/ttconv";
+    changelog = "https://github.com/sandflow/ttconv/releases/tag/${finalAttrs.version}";
+    mainProgram = "tt";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.sfrijters ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a48c1f552066..0fa065e0ab76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20774,6 +20774,8 @@ self: super: with self; {
 
   ttach = callPackage ../development/python-modules/ttach { };
 
+  ttconv = callPackage ../development/python-modules/ttconv { };
+
   ttfautohint-py = callPackage ../development/python-modules/ttfautohint-py { };
 
   ttkbootstrap = callPackage ../development/python-modules/ttkbootstrap { };
