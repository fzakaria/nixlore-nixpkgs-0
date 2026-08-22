From: "Guy-Marc APRIN" <2026@gm.casa>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lsgpus: init at 0.2.6
Date: Sat, 22 Aug 2026 11:48:16 +0000
Message-ID: <555371.patch.0ffac3101cec@nixpkgs.nixlore.dev>
In-Reply-To: <555371@nixpkgs.nixlore.dev>
References: <555371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555371/commits/0ffac3101cecc9d48becd0118978ad60467f4b26
X-GitHub-Login: AGuyMarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsgpus/package.nix | 52 ++++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ls/lsgpus/package.nix

diff --git a/pkgs/by-name/ls/lsgpus/package.nix b/pkgs/by-name/ls/lsgpus/package.nix
new file mode 100644
index 000000000000..c325b9ea5b6c
--- /dev/null
+++ b/pkgs/by-name/ls/lsgpus/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lsgpus";
+  version = "0.2.6";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "AGuyMarc";
+    repo = "lsgpu";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-IQoZ55WNZdqwq1w23P1Oy4badJvxv69RUTQ7xM/+EJI=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage lsgpus.1
+  '';
+
+  # The Python module is "lsgpu"; the installed program is "lsgpus"
+  # ("lsgpu" is already taken by /usr/bin/lsgpu from igt-gpu-tools).
+  pythonImportsCheck = [ "lsgpu" ];
+
+  # The unittest suite only invokes the script itself (--help/--version) and
+  # mocks everything else, so it runs without a GPU or nvidia-smi/rocm-smi.
+  nativeCheckInputs = [ python3Packages.unittestCheckHook ];
+  unittestFlagsArray = [
+    "-s"
+    "tests"
+    "-v"
+  ];
+
+  meta = {
+    description = "List GPUs with details — like lscpu/lsusb but for graphics cards";
+    homepage = "https://github.com/AGuyMarc/lsgpu";
+    changelog = "https://github.com/AGuyMarc/lsgpu/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "lsgpus";
+    maintainers = with lib.maintainers; [ guy-marc-aprin ];
+    platforms = lib.platforms.linux;
+  };
+})
