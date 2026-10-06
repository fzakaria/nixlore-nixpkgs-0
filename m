From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python3Packages.nvsmi: init at 0.4.2
Date: Tue, 06 Oct 2026 03:41:30 +0000
Message-ID: <570735.patch.80885fb9b3e4@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/80885fb9b3e4ed8f8c3c1372ddd9cb4ad99aa641
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nvsmi/default.nix          | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvsmi/default.nix

diff --git a/pkgs/development/python-modules/nvsmi/default.nix b/pkgs/development/python-modules/nvsmi/default.nix
new file mode 100644
index 000000000000..d56696d54f7c
--- /dev/null
+++ b/pkgs/development/python-modules/nvsmi/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nvsmi";
+  version = "0.4.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-waORx8Ta3G7FcpCf8DckUdRk663BROWqX7vMiT3Le/o=";
+  };
+
+  # Packaged before poetry split its build backend out into poetry-core, so the declared backend no
+  # longer exists. Unmaintained since 2020, so this will not be fixed upstream.
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace-fail 'poetry>=0.12' 'poetry-core'
+  '';
+
+  build-system = [ poetry-core ];
+
+  # The test suite needs an NVIDIA GPU and a working nvidia-smi.
+  doCheck = false;
+
+  pythonImportsCheck = [ "nvsmi" ];
+
+  meta = {
+    description = "Friendly wrapper to nvidia-smi";
+    homepage = "https://github.com/pmav99/nvsmi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ giggio ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36ab32a296a3..a7949a44d609 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12620,6 +12620,8 @@ self: super: with self; {
 
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
+  nvsmi = callPackage ../development/python-modules/nvsmi { };
+
   nvtx = callPackage ../development/python-modules/nvtx {
     # Only for its source and versions. Every CUDA package set from 12.9 on has the same source
     # build, while earlier ones (possibly the default cudaPackages) use the redistributable.
