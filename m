From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.neurio: init at 0.3.1
Date: Sat, 16 Aug 2025 05:22:59 +0000
Message-ID: <434145.patch.76c7c744c505@nixpkgs.nixlore.dev>
In-Reply-To: <434145@nixpkgs.nixlore.dev>
References: <434145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434145/commits/76c7c744c5056912eb0cfdd71493092e7ff0d0ed
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/neurio/default.nix         | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/neurio/default.nix

diff --git a/pkgs/development/python-modules/neurio/default.nix b/pkgs/development/python-modules/neurio/default.nix
new file mode 100644
index 000000000000..c59f8bc67477
--- /dev/null
+++ b/pkgs/development/python-modules/neurio/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  requests,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "neurio";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jordanh";
+    repo = "neurio-python";
+    tag = version;
+    hash = "sha256-Kyjx+76OR3fpA9p/Zg7S4/vuGuNU2kb022BijoNMSUI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Project has tests but they require actual API credentials
+  doCheck = false;
+
+  pythonImportsCheck = [ "neurio" ];
+
+  meta = {
+    description = "Neurio energy sensor and appliance automation API library";
+    homepage = "https://github.com/jordanh/neurio-python";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 74ca9d727350..1a2e03fa5967 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10353,6 +10353,8 @@ self: super: with self; {
 
   neuralfoil = callPackage ../development/python-modules/neuralfoil { };
 
+  neurio = callPackage ../development/python-modules/neurio { };
+
   neurokit2 = callPackage ../development/python-modules/neurokit2 { };
 
   neuron-full = pkgs.neuron-full.override { python3 = python; };
