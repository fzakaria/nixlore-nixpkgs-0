From: "Gabriel Santos de Souza" <gabriel.santosdesouza@dcomp.ufs.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consumo: init at 0.13.0
Date: Fri, 20 Mar 2026 12:24:24 +0000
Message-ID: <501618.patch.bae385375472@nixpkgs.nixlore.dev>
In-Reply-To: <501618@nixpkgs.nixlore.dev>
References: <501618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501618/commits/bae38537547209c989725d68c9949118cb571c5a
X-GitHub-Login: gbr-ufs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/consumo/package.nix | 63 +++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix  |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/co/consumo/package.nix

diff --git a/pkgs/by-name/co/consumo/package.nix b/pkgs/by-name/co/consumo/package.nix
new file mode 100644
index 000000000000..1d19a8c72213
--- /dev/null
+++ b/pkgs/by-name/co/consumo/package.nix
@@ -0,0 +1,63 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "consumo";
+  version = "0.13.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gbr-ufs";
+    repo = "consumo";
+    tag = finalAttrs.version;
+    hash = "sha256-qVvXD7JaaCwVL9WV6SeIN2j5HLEotYEi+X6cYUJxL0Q=";
+  };
+
+  build-system = [ python3Packages.uv-build ];
+
+  dependencies = with python3Packages; [
+    av
+    beautifulsoup4
+    brotli
+    lxml
+    pydantic
+    pymupdf
+    python-magic
+    trafilatura
+    typer
+    yt-dlp
+    zstandard
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  /*
+    False positive from pythonRuntimeDepsCheckHook:
+      - "bs4" is the import name for beautifulsoup4 (not the PyPI
+        package name)
+  */
+  pythonRemoveDeps = [
+    "bs4"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    changelog = "https://github.com/gbr-ufs/consumo/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    description = "Content consumption analyzer CLI";
+    homepage = "https://gbr-ufs.github.io/consumo/";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "consumo";
+    maintainers = with lib.maintainers; [ gbr-ufs ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1903ee62e571..ba83c44008dd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3180,6 +3180,8 @@ self: super: with self; {
 
   consul = callPackage ../development/python-modules/consul { };
 
+  consumo = toPythonModule (pkgs.consumo.override { python3Packages = self; });
+
   container-inspector = callPackage ../development/python-modules/container-inspector { };
 
   contexter = callPackage ../development/python-modules/contexter { };
