From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] peakrdl-cheader: init at 1.0.0
Date: Mon, 10 Nov 2025 20:01:10 +0000
Message-ID: <460459.patch.92efb4f1f5e1@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/92efb4f1f5e1293d87040e91a56c63ee38d528dc
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../peakrdl-cheader/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakrdl-cheader/default.nix

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
new file mode 100644
index 000000000000..f3c6287ee576
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  jinja2,
+  lib,
+  peakrdl,
+  setuptools,
+  setuptools-scm,
+  systemrdl-compiler,
+}:
+
+buildPythonPackage rec {
+  pname = "peakrdl-cheader";
+  version = "1.0.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "PeakRDL-cheader";
+    tag = "v${version}";
+    hash = "sha256-1LxKGCea5ClKmrArl+CM6ZRpiTh2ThbYSe9TYYHjRlY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    jinja2
+    peakrdl
+    systemrdl-compiler
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "C Header generator for a SystemRDL definition";
+    homepage = "https://peakrdl-cheader.readthedocs.io/";
+    license = lib.licenses.lgpl3;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f0c914ad5f8b..3bbad9b156b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11872,6 +11872,8 @@ self: super: with self; {
 
   peakrdl = callPackage ../development/python-modules/peakrdl { };
 
+  peakrdl-cheader = callPackage ../development/python-modules/peakrdl-cheader { };
+
   peakrdl-ipxact = callPackage ../development/python-modules/peakrdl-ipxact { };
 
   peakrdl-regblock = callPackage ../development/python-modules/peakrdl-regblock { };
