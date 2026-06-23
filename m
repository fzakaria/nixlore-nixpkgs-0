From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.meshpy: init at 2026.1
Date: Tue, 23 Jun 2026 17:16:47 +0000
Message-ID: <534671.patch.aa384f349631@nixpkgs.nixlore.dev>
In-Reply-To: <534671@nixpkgs.nixlore.dev>
References: <534671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534671/commits/aa384f349631f9214dc2ffac019d074bcf91e615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshpy/default.nix         | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshpy/default.nix

diff --git a/pkgs/development/python-modules/meshpy/default.nix b/pkgs/development/python-modules/meshpy/default.nix
new file mode 100644
index 000000000000..8938e9d938ab
--- /dev/null
+++ b/pkgs/development/python-modules/meshpy/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  matplotlib,
+  meson-python,
+  numpy,
+  pybind11,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "meshpy";
+  version = "2026.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "inducer";
+    repo = "meshpy";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mqkhCsozS2PkmIiLIS8A7vZXpESDsiIF5hC90m0QO64=";
+  };
+
+  build-system = [
+    meson-python
+    numpy
+    pybind11
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # avoid import shadow
+    rm -r meshpy
+  '';
+
+  pytestFlags = [
+    "./test"
+  ];
+
+  pythonImportsCheck = [ "meshpy" ];
+
+  meta = {
+    description = "2D/3D simplicial mesh generator interface";
+    homepage = "https://github.com/inducer/meshpy/";
+    license = with lib.licenses; [
+      unfree # Triangle License
+      agpl3Plus # TetGen License
+      mit # Wrapper licenses
+    ];
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fb4bcc92550..ee34bb10072e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9969,6 +9969,8 @@ self: super: with self; {
 
   meshlabxml = callPackage ../development/python-modules/meshlabxml { };
 
+  meshpy = callPackage ../development/python-modules/meshpy { };
+
   meshtastic = callPackage ../development/python-modules/meshtastic { };
 
   meson = toPythonModule (
