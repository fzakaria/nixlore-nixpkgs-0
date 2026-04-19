From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shadowtools: init at 3.3.0
Date: Sun, 19 Apr 2026 19:29:17 +0000
Message-ID: <511525.patch.e66eb93add1e@nixpkgs.nixlore.dev>
In-Reply-To: <511525@nixpkgs.nixlore.dev>
References: <511525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511525/commits/e66eb93add1e2e1bd335691d1ece66e2ea5e87d4
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shadowtools/package.nix | 88 +++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/sh/shadowtools/package.nix

diff --git a/pkgs/by-name/sh/shadowtools/package.nix b/pkgs/by-name/sh/shadowtools/package.nix
new file mode 100644
index 000000000000..af361ca234e9
--- /dev/null
+++ b/pkgs/by-name/sh/shadowtools/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  bash,
+  coreutils,
+  fetchFromGitHub,
+  python3Packages,
+  shadow-network-simulator,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "shadowtools";
+  version = "3.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "shadow";
+    repo = "shadow";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-kgWvrnpWUJ5OWy2+luju8SHDRcveVbdfCKntDgxVj0o=";
+  };
+
+  __structuredAttrs = true;
+
+  postUnpack = ''
+    sourceRoot="$sourceRoot/shadowtools"
+  '';
+
+  postPatch = ''
+    # Upstream currently ships `shadowtools` from the Shadow release tarball but
+    # leaves its Python package version at a placeholder `0.0.1`.
+    # Patch it to the corresponding Shadow release so the built metadata matches
+    # the source we are packaging.
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "0.0.1"' 'version = "${finalAttrs.version}"'
+
+    # `shadow-exec` runs commands through a managed `bash` process inside Shadow.
+    # In regular distro environments that shell tends to have a usable default
+    # search path, but the Nix-packaged `bash` does not. Forward the launcher's
+    # PATH into the managed process so wrapped runtime tools such as `shadow`,
+    # `bash`, and basic coreutils commands are available there as well.
+    oldProcessDef=$'path="bash",\n                        args=['
+    newProcessDef=$'environment={"PATH":os.environ.get("PATH","")},path="bash",\nargs=['
+
+    substituteInPlace src/shadowtools/shadow_exec.py \
+      --replace-fail 'import argparse' \
+        $'import argparse\nimport os' \
+      --replace-fail "$oldProcessDef" "$newProcessDef"
+  '';
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [ pyyaml ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  makeWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [
+      bash
+      coreutils
+      shadow-network-simulator
+    ])
+  ];
+
+  pythonImportsCheck = [
+    "shadowtools.config"
+    "shadowtools.shadow_exec"
+  ];
+
+  # Upstream's tests run real Shadow simulations. Those start by reading host
+  # CPU topology from `/sys/devices/system/cpu/online`, which is unavailable in
+  # the Nix build sandbox, so the test suite aborts before reaching the Python
+  # assertions. Keep the package-level smoke test to remote/manual validation
+  # outside the sandbox instead.
+  doCheck = false;
+
+  meta = {
+    description = "Python tools for the Shadow network simulator";
+    homepage = "https://shadow.github.io/";
+    changelog = "https://github.com/shadow/shadow/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd3;
+    mainProgram = "shadow-exec";
+    maintainers = with lib.maintainers; [ starius ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
