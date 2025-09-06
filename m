From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.meshcore: init at 2.1.5
Date: Sat, 06 Sep 2025 15:05:04 +0000
Message-ID: <440687.patch.87f19f9c8ca7@nixpkgs.nixlore.dev>
In-Reply-To: <440687@nixpkgs.nixlore.dev>
References: <440687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440687/commits/87f19f9c8ca7ffa35b2659d7b51f8e4b9f1b293a
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meshcore/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/meshcore/default.nix

diff --git a/pkgs/development/python-modules/meshcore/default.nix b/pkgs/development/python-modules/meshcore/default.nix
new file mode 100644
index 000000000000..9be5d1a5f0e9
--- /dev/null
+++ b/pkgs/development/python-modules/meshcore/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  bleak,
+  pycayennelpp,
+  pyserial-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "meshcore";
+  version = "2.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-gXofzLmydfN0Shrrlbwk+6Rr2kARPqypP6+43rHZOJE=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bleak
+    pycayennelpp
+    pyserial-asyncio
+  ];
+
+  pythonImportsCheck = [ "meshcore" ];
+
+  meta = with lib; {
+    description = "Python library for communicating with meshcore companion radios";
+    homepage = "https://github.com/meshcore-dev/meshcore_py";
+    license = licenses.mit;
+    maintainers = [ maintainers.haylin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 868696153ff8..5e6de0cfef73 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9177,6 +9177,8 @@ self: super: with self; {
 
   meshcat = callPackage ../development/python-modules/meshcat { };
 
+  meshcore = callPackage ../development/python-modules/meshcore { };
+
   meshio = callPackage ../development/python-modules/meshio { };
 
   meshlabxml = callPackage ../development/python-modules/meshlabxml { };
