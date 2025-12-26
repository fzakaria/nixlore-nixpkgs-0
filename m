From: "Duran" <duranjeppe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.rocketcea: init at 1.2.1
Date: Fri, 26 Dec 2025 06:37:00 +0000
Message-ID: <474253.patch.4349cb04b327@nixpkgs.nixlore.dev>
In-Reply-To: <474253@nixpkgs.nixlore.dev>
References: <474253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474253/commits/4349cb04b3279bbadc2f1bf2d03cc0b2cf23c5fc
X-GitHub-Login: duranmartin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rocketcea/default.nix      | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/rocketcea/default.nix

diff --git a/pkgs/development/python-modules/rocketcea/default.nix b/pkgs/development/python-modules/rocketcea/default.nix
new file mode 100644
index 000000000000..8e23bc4f6180
--- /dev/null
+++ b/pkgs/development/python-modules/rocketcea/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gfortran,
+  meson,
+  ninja,
+  meson-python,
+  setuptools,
+  wheel,
+  numpy,
+  scipy,
+  matplotlib,
+}:
+
+buildPythonPackage rec {
+  pname = "rocketcea";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sonofeft";
+    repo = "RocketCEA";
+    tag = "v${version}";
+    hash = "sha256-nklc6aofTeOT8LJ//c8R/Ch9tJueJ+yHKLVsMukKmnY=";
+  };
+
+  nativeBuildInputs = [
+    gfortran
+    meson
+    ninja
+  ];
+
+  build-system = [
+    meson-python
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+    matplotlib
+  ];
+
+  pythonImportsCheck = [ "rocketcea" ];
+
+  meta = {
+    description = "RocketCEA: Wraps NASA CEA for rocket propulsion analysis";
+    homepage = "https://github.com/sonofeft/RocketCEA";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ duranmartin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 159bf67230b3..a595307be927 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16721,6 +16721,8 @@ self: super: with self; {
 
   rocket-errbot = callPackage ../development/python-modules/rocket-errbot { };
 
+  rocketcea = callPackage ../development/python-modules/rocketcea { };
+
   rocketchat-api = callPackage ../development/python-modules/rocketchat-api { };
 
   rocksdict = callPackage ../development/python-modules/rocksdict { };
