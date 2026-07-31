From: "tincotema" <tincotema@tincotema.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pytango: init at 10.3.1
Date: Fri, 31 Jul 2026 06:34:45 +0000
Message-ID: <547650.patch.80a258587cad@nixpkgs.nixlore.dev>
In-Reply-To: <547650@nixpkgs.nixlore.dev>
References: <547650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547650/commits/80a258587cad5bb7a62c458e37075ac58c17ce2c
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytango/default.nix        | 99 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytango/default.nix

diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
new file mode 100644
index 000000000000..72f59ebd6e6c
--- /dev/null
+++ b/pkgs/development/python-modules/pytango/default.nix
@@ -0,0 +1,99 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  scikit-build-core,
+  pybind11,
+  pybind11-stubgen,
+  ruff,
+  typing-extensions,
+  numpy,
+  cmake,
+  ninja,
+  psutil,
+  docstring-parser,
+  packaging,
+  zeromq,
+  cppzmq,
+  omniorb,
+  tango-cpp,
+  opentelemetry-cpp,
+  opentelemetry-api,
+  opentelemetry-sdk,
+  opentelemetry-exporter-otlp-proto-grpc,
+  opentelemetry-exporter-otlp-proto-http,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pytango";
+  version = "10.3.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-uFEJFeT4WbK5d1sjZBqy4tVpM8niDYnxMj7g1Vw88Ec=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  postPatch = ''
+    patchShebangs cmake/gen_stubs.sh
+  '';
+
+  build-system = [
+    scikit-build-core
+    pybind11
+    numpy
+    pybind11-stubgen
+    ruff
+    typing-extensions
+  ];
+
+  # nixpkgs currently has tango-cpp at 10.3.0. PyTango's own compatibility
+  # rule is that libtango/cppTango and pytango should share the same
+  # major.minor (10.3 here) - patch version doesn't need to match, so
+  # 10.3.0 cppTango + 10.3.1 pytango is fine. Re-check this if either side
+  # gets bumped later.
+  buildInputs = [
+    zeromq
+    cppzmq
+    omniorb
+    tango-cpp
+    opentelemetry-cpp
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  dependencies = [
+    typing-extensions
+    numpy
+    psutil
+    docstring-parser
+    packaging
+  ];
+
+  passthru.optional-dependencies = {
+    telemetry = [
+      opentelemetry-api
+      opentelemetry-sdk
+      opentelemetry-exporter-otlp-proto-grpc
+      opentelemetry-exporter-otlp-proto-http
+    ];
+  };
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "tango" ];
+
+  meta = {
+    description = "Python bindings for the cppTango library, part of the Tango Distributed Control System toolkit";
+    homepage = "https://www.tango-controls.org/";
+    changelog = "https://gitlab.com/tango-controls/pytango/-/releases";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ tincotema ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..c2d4dc782a7d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15990,6 +15990,8 @@ self: super: with self; {
 
   pytaglib = callPackage ../development/python-modules/pytaglib { };
 
+  pytango = callPackage ../development/python-modules/pytango { };
+
   pytankerkoenig = callPackage ../development/python-modules/pytankerkoenig { };
 
   pytap2 = callPackage ../development/python-modules/pytap2 { };
