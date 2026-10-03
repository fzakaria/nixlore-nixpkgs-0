From: "Jean-Ralph Aviles" <jeanralph.aviles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.toolrack, sshoot: init at 3.1.0, 1.6.0
Date: Sat, 03 Oct 2026 19:05:06 +0000
Message-ID: <569928.patch.85e275124c8b@nixpkgs.nixlore.dev>
In-Reply-To: <569928@nixpkgs.nixlore.dev>
References: <569928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569928/commits/85e275124c8b0ffc5bf3195b6721d03d6b52f970
X-GitHub-Login: jeanralphaviles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex GPT-5.6 Terra
---
 pkgs/by-name/ss/sshoot/package.nix            | 53 +++++++++++++++++++
 .../python-modules/toolrack/default.nix       | 35 ++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/ss/sshoot/package.nix
 create mode 100644 pkgs/development/python-modules/toolrack/default.nix

diff --git a/pkgs/by-name/ss/sshoot/package.nix b/pkgs/by-name/ss/sshoot/package.nix
new file mode 100644
index 000000000000..c7e9909a311f
--- /dev/null
+++ b/pkgs/by-name/ss/sshoot/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  fetchPypi,
+  python3Packages,
+  sshuttle,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "sshoot";
+  version = "1.6.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-NaT1XZTriuz7h1qgba3MOA2scqLjawYtn98H17RHMzA=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  postPatch = ''
+    substituteInPlace sshoot/manager.py \
+      --replace-fail '"sshuttle"' '"${lib.getExe sshuttle}"'
+  '';
+
+  dependencies = with python3Packages; [
+    argcomplete
+    prettytable
+    pyyaml
+    pyxdg
+    toolrack
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "sshoot" ];
+
+  meta = {
+    homepage = "https://github.com/albertodonato/sshoot";
+    description = "Manage sshuttle VPN sessions";
+    longDescription = ''
+      Command-line interface to manage multiple sshuttle VPN sessions.
+      sshuttle creates a VPN connection from your machine to any remote server that you can connect to via ssh.
+      sshoot allows to define multiple VPN sessions using sshuttle and start/stop them as needed.
+      It supports configuration options for most of sshuttle's features, providing flexible configuration for profiles.
+    '';
+    mainProgram = "sshoot";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ jeanralphaviles ];
+  };
+})
diff --git a/pkgs/development/python-modules/toolrack/default.nix b/pkgs/development/python-modules/toolrack/default.nix
new file mode 100644
index 000000000000..bbb0f5281e71
--- /dev/null
+++ b/pkgs/development/python-modules/toolrack/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  pytest,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "toolrack";
+  version = "3.1.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-BtLDgnv1iso0ZwxbGy1rlHh/DFqcfazY11ixElKjvE4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ pytest ];
+
+  pythonImportsCheck = [ "toolrack.script" ];
+
+  meta = {
+    description = "Collection of miscellaneous utility functions and classes";
+    homepage = "https://github.com/albertodonato/toolrack";
+    changelog = "https://github.com/albertodonato/toolrack/blob/${finalAttrs.version}/CHANGES.rst";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ jeanralphaviles ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb7a7171c530..45cd9f583b38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20944,6 +20944,8 @@ self: super: with self; {
 
   tonewinner-rs232 = callPackage ../development/python-modules/tonewinner-rs232 { };
 
+  toolrack = callPackage ../development/python-modules/toolrack { };
+
   toolz = callPackage ../development/python-modules/toolz { };
 
   toonapi = callPackage ../development/python-modules/toonapi { };
