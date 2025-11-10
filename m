From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] peakrdl-rust: init at 0.4.0
Date: Mon, 10 Nov 2025 20:01:11 +0000
Message-ID: <460459.patch.4ab6bb88144a@nixpkgs.nixlore.dev>
In-Reply-To: <460459@nixpkgs.nixlore.dev>
References: <460459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460459/commits/4ab6bb88144a097de9f954684d667aaefd006a4b
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/peakrdl-rust/default.nix   | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/peakrdl-rust/default.nix

diff --git a/pkgs/development/python-modules/peakrdl-rust/default.nix b/pkgs/development/python-modules/peakrdl-rust/default.nix
new file mode 100644
index 000000000000..ecacee72a6a2
--- /dev/null
+++ b/pkgs/development/python-modules/peakrdl-rust/default.nix
@@ -0,0 +1,40 @@
+{
+  buildPythonPackage,
+  case-converter,
+  fetchFromGitHub,
+  jinja2,
+  lib,
+  peakrdl,
+  systemrdl-compiler,
+  uv-build,
+}:
+
+buildPythonPackage rec {
+  pname = "peakrdl-rust";
+  version = "0.4.0";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "darsor";
+    repo = "PeakRDL-rust";
+    tag = "v${version}";
+    hash = "sha256-MD0iMdNFvu/V/yWnivJ9cbE0/d77bsoCVScpMMGMG/I=";
+  };
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    case-converter
+    jinja2
+    peakrdl
+    systemrdl-compiler
+  ];
+
+  meta = {
+    description = "Generate a Rust crate from SystemRDL for accessing control/status registers";
+    homepage = "https://peakrdl-rust.readthedocs.io/";
+    license = lib.licenses.lgpl21Only;
+    maintainers = [ lib.maintainers.jmbaur ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3bbad9b156b7..307eb953d369 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11878,6 +11878,8 @@ self: super: with self; {
 
   peakrdl-regblock = callPackage ../development/python-modules/peakrdl-regblock { };
 
+  peakrdl-rust = callPackage ../development/python-modules/peakrdl-rust { };
+
   peakutils = callPackage ../development/python-modules/peakutils { };
 
   peaqevcore = callPackage ../development/python-modules/peaqevcore { };
