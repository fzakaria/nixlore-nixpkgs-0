From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python313Packages.modelscope: init at 1.31.0
Date: Tue, 28 Oct 2025 00:05:46 +0000
Message-ID: <456329.patch.56e44c5ec57a@nixpkgs.nixlore.dev>
In-Reply-To: <456329@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329/commits/56e44c5ec57ac62f4f340b2c1d40798f5031340c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/modelscope/default.nix     | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/modelscope/default.nix

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
new file mode 100644
index 000000000000..cfbd2791d11b
--- /dev/null
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  filelock,
+  requests,
+  tqdm,
+}:
+
+let
+  version = "1.31.0";
+in
+buildPythonPackage {
+  pname = "modelscope";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelscope";
+    repo = "modelscope";
+    tag = "v${version}";
+    hash = "sha256-3o3iI4LGDSsF36jnrUTN3bBaM8XGCw+msIPS3WauMNQ=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "exec(compile(f.read(), version_file, 'exec'))" "ns = {}; exec(compile(f.read(), version_file, 'exec'), ns)" \
+      --replace-fail "return locals()['__version__']" "return ns['__version__']"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    filelock
+    requests
+    setuptools
+    tqdm
+  ];
+
+  doCheck = false; # need network
+
+  pythonImportsCheck = [ "modelscope" ];
+
+  meta = {
+    description = "Bring the notion of Model-as-a-Service to life";
+    homepage = "https://github.com/modelscope/modelscope";
+    license = lib.licenses.asl20;
+    mainProgram = "modelscope";
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 52102aced862..ddad1006871a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9745,6 +9745,8 @@ self: super: with self; {
 
   modeled = callPackage ../development/python-modules/modeled { };
 
+  modelscope = callPackage ../development/python-modules/modelscope { };
+
   modern-colorthief = callPackage ../development/python-modules/modern-colorthief { };
 
   moderngl = callPackage ../development/python-modules/moderngl { };
