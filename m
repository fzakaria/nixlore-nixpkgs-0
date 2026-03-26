From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ford: init at 7.0.13
Date: Thu, 26 Mar 2026 08:41:00 +0000
Message-ID: <503674.patch.9e595890b282@nixpkgs.nixlore.dev>
In-Reply-To: <503674@nixpkgs.nixlore.dev>
References: <503674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503674/commits/9e595890b2825b603331e18b4ba235213d744340
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/ford/package.nix | 64 ++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/fo/ford/package.nix

diff --git a/pkgs/by-name/fo/ford/package.nix b/pkgs/by-name/fo/ford/package.nix
new file mode 100644
index 000000000000..c2f5f3ebfd4c
--- /dev/null
+++ b/pkgs/by-name/fo/ford/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gfortran,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "ford";
+  version = "7.0.13";
+
+  src = fetchFromGitHub {
+    owner = "Fortran-FOSS-Programmers";
+    repo = "ford";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+pz4YvMmr7QIqrORJg0F2W7m20FTrItHCC+AmcDp284=";
+  };
+
+  pyproject = true;
+
+  nativeBuildInputs = [ python3Packages.pythonRelaxDepsHook ];
+
+  pythonRelaxDeps = [
+    "markdown"
+    "markdown-include"
+    "toposort"
+    "graphviz"
+  ];
+
+  build-system = with python3Packages; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3Packages; [
+    markdown
+    markdown-include
+    toposort
+    jinja2
+    pygments
+    beautifulsoup4
+    graphviz
+    tqdm
+    tomli
+    rich
+    pcpp
+    python-markdown-math
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    tomli-w
+    pcpp
+    gfortran
+  ];
+
+  meta = {
+    description = "Fortran documentation system";
+    mainProgram = "ford";
+    homepage = "https://github.com/Fortran-FOSS-Programmers/ford";
+    license = [ lib.licenses.gpl3Only ];
+    maintainers = [ lib.maintainers.sheepforce ];
+  };
+})
