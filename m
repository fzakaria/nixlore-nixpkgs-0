From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clangd-tidy: init at 1.1.0.post2
Date: Sat, 03 Jan 2026 02:01:30 +0000
Message-ID: <476471.patch.ac706f6c2390@nixpkgs.nixlore.dev>
In-Reply-To: <476471@nixpkgs.nixlore.dev>
References: <476471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476471/commits/ac706f6c239010e97b1b2d54ebd98c35e9fa3b1e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/lljbash/clangd-tidy
---
 pkgs/by-name/cl/clangd-tidy/package.nix | 42 +++++++++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/cl/clangd-tidy/package.nix

diff --git a/pkgs/by-name/cl/clangd-tidy/package.nix b/pkgs/by-name/cl/clangd-tidy/package.nix
new file mode 100644
index 000000000000..ca3f876038a7
--- /dev/null
+++ b/pkgs/by-name/cl/clangd-tidy/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "clangd-tidy";
+  version = "1.1.0.post2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "lljbash";
+    repo = "clangd-tidy";
+    rev = "v${version}";
+    hash = "sha256-ozFJVZhOl/h7BAyp7abHd+VDFRZ8R+cN3j/sEcoIfjk=";
+  };
+
+  build-system = [
+    python3.pkgs.setuptools
+    python3.pkgs.setuptools-scm
+  ];
+
+  dependencies = [
+    python3.pkgs.attrs
+    python3.pkgs.cattrs
+    python3.pkgs.tqdm
+    python3.pkgs.typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "clangd_tidy"
+  ];
+
+  meta = {
+    description = "A faster alternative to clang-tidy";
+    homepage = "https://github.com/lljbash/clangd-tidy";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "clangd-tidy";
+  };
+}
