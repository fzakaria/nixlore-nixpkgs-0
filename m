From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] peakrdl-ipxact: init at 3.5.0
Date: Mon, 10 Nov 2025 20:01:09 +0000
Message-ID: <460459.patch.30163f424c01@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/30163f424c01fe1571b9eba1545deb6da2ea282b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peakrdl-ipxact/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakrdl-ipxact/default.nix

diff --git a/pkgs/development/python-modules/peakrdl-ipxact/default.nix b/pkgs/development/python-modules/peakrdl-ipxact/default.nix
new file mode 100644
index 000000000000..f8fdd217bc75
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl-ipxact/default.nix
@@ -0,0 +1,43 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  peakrdl,
+  setuptools,
+  setuptools-scm,
+  systemrdl-compiler,
+}:
+
+buildPythonPackage rec {
+  pname = "peakrdl-ipxact";
+  version = "3.5.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "PeakRDL-ipxact";
+    tag = "v${version}";
+    hash = "sha256-GFHgIyK82dt+/t0XbDdk61q0DXUOabxtjlhZhgacUVA=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    peakrdl
+    systemrdl-compiler
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Import and export IP-XACT XML register models";
+    homepage = "http://peakrdl-ipxact.readthedocs.io/";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 609f1fe07eeb..f0c914ad5f8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11872,6 +11872,8 @@ self: super: with self; {
 
   peakrdl = callPackage ../development/python-modules/peakrdl { };
 
+  peakrdl-ipxact = callPackage ../development/python-modules/peakrdl-ipxact { };
+
   peakrdl-regblock = callPackage ../development/python-modules/peakrdl-regblock { };
 
   peakutils = callPackage ../development/python-modules/peakutils { };
