From: "Benedikt Broich" <b.broich@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.myenergi: init at 0.2.3
Date: Sat, 03 Jan 2026 12:36:15 +0000
Message-ID: <476576.patch.e8957896b8ad@nixpkgs.nixlore.dev>
In-Reply-To: <476576@nixpkgs.nixlore.dev>
References: <476576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476576/commits/e8957896b8ad4a19fd30483475292c3fa0139f60
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/myenergi/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/myenergi/default.nix

diff --git a/pkgs/development/python-modules/myenergi/default.nix b/pkgs/development/python-modules/myenergi/default.nix
new file mode 100644
index 000000000000..5474ecacae7e
--- /dev/null
+++ b/pkgs/development/python-modules/myenergi/default.nix
@@ -0,0 +1,45 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  lib,
+  setuptools,
+  httpx,
+  pycognito,
+}:
+buildPythonPackage rec {
+  name = "myenergi";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "CJNE";
+    repo = "pymyenergi";
+    tag = version;
+    hash = "sha256-nWeaL54a0Eu4Rv6zhNcCA++ypMQfrUdYLuOAMSUq9H0=";
+  };
+
+  doCheck = false;
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace '"pytest-runner"' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    httpx
+    pycognito
+  ];
+
+  pythonImportsCheck = [
+    "myenergi"
+  ];
+
+  meta = {
+    homepage = "https://github.com/rjpearce/myenergi-python";
+    description = "Implementation of the API used by the MyEnergi application";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ benediktbroich ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6bb7a027f12..10c259794082 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10340,6 +10340,8 @@ self: super: with self; {
 
   mxnet = callPackage ../development/python-modules/mxnet { };
 
+  myenergi = callPackage ../development/python-modules/myenergi { };
+
   myfitnesspal = callPackage ../development/python-modules/myfitnesspal { };
 
   mygene = callPackage ../development/python-modules/mygene { };
