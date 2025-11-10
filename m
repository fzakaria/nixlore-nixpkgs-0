From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] peakrdl-markdown: init at 1.0.3
Date: Mon, 10 Nov 2025 20:01:13 +0000
Message-ID: <460459.patch.eef3aa001ac8@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/eef3aa001ac827138767f74552a4f80b11f61cae
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../peakrdl-markdown/default.nix              | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakrdl-markdown/default.nix

diff --git a/pkgs/development/python-modules/peakrdl-markdown/default.nix b/pkgs/development/python-modules/peakrdl-markdown/default.nix
new file mode 100644
index 000000000000..eb59158f6ad8
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl-markdown/default.nix
@@ -0,0 +1,39 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  lib,
+  peakrdl,
+  py-markdown-table,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "peakrdl-markdown";
+  version = "1.0.3";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "SystemRDL";
+    repo = "PeakRDL-markdown";
+    tag = "v${version}";
+    hash = "sha256-Dt8FxnvvXY9nVhFehIcfSC9mFbbEzEuaVnBMu032dug=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    peakrdl
+    py-markdown-table
+  ];
+
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  meta = {
+    description = "Export Markdown description from the systemrdl-compiler register model";
+    homepage = "https://peakrdl-markdown.readthedocs.io/";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e9e04e098eb6..59cd56ae87ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11876,6 +11876,8 @@ self: super: with self; {
 
   peakrdl-ipxact = callPackage ../development/python-modules/peakrdl-ipxact { };
 
+  peakrdl-markdown = callPackage ../development/python-modules/peakrdl-markdown { };
+
   peakrdl-regblock = callPackage ../development/python-modules/peakrdl-regblock { };
 
   peakrdl-rust = callPackage ../development/python-modules/peakrdl-rust { };
