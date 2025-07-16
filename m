From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] polyfile: init at 0.5.5
Date: Wed, 16 Jul 2025 23:06:46 +0000
Message-ID: <425946.patch.dc4f0aaa7a41@nixpkgs.nixlore.dev>
In-Reply-To: <425946@nixpkgs.nixlore.dev>
References: <425946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425946/commits/dc4f0aaa7a41d067f261c1f07a3c73f24aa7ff54
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polyfile/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/po/polyfile/package.nix

diff --git a/pkgs/by-name/po/polyfile/package.nix b/pkgs/by-name/po/polyfile/package.nix
new file mode 100644
index 000000000000..1cea8252d137
--- /dev/null
+++ b/pkgs/by-name/po/polyfile/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  git,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "polyfile";
+  version = "0.5.5";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "trailofbits";
+    repo = pname;
+    tag = "v${version}";
+    hash = "sha256-o/hKgfdUWAgLByMk4/2DgEBTvUhidjIhyeyQuJR3YBo=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ git ];
+
+  dependencies = with python3Packages; [
+    abnf
+    chardet
+    cint
+    fickling
+    graphviz
+    intervaltree
+    jinja2
+    kaitaistruct
+    networkx
+    pdfminer-six
+    pillow
+    pyyaml
+    setuptools
+  ];
+
+  build-system = with python3Packages; [ setuptools ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    distutils
+  ];
+
+  disabledTestPaths = [
+    "tests/test_corkami.py" # requires network
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A utility to recursively map the structure of a file.";
+    homepage = "https://github.com/trailofbits/polyfile";
+    license = licenses.asl20;
+    mainProgram = "polyfile";
+    maintainers = with maintainers; [ feyorsh ];
+  };
+}
