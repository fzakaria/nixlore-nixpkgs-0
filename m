From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.speak2mary: init at 1.5.0
Date: Thu, 07 Aug 2025 17:55:52 +0000
Message-ID: <431808.patch.5b51168e8242@nixpkgs.nixlore.dev>
In-Reply-To: <431808@nixpkgs.nixlore.dev>
References: <431808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431808/commits/5b51168e8242dcb2b9f4b257f25548ccef0732ec
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/speak2mary/default.nix     | 31 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/python-modules/speak2mary/default.nix

diff --git a/pkgs/development/python-modules/speak2mary/default.nix b/pkgs/development/python-modules/speak2mary/default.nix
new file mode 100644
index 000000000000..cb5bd25a4ffc
--- /dev/null
+++ b/pkgs/development/python-modules/speak2mary/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "speak2mary";
+  version = "1.5.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-5W2E/leT/IiXFVXD+LSPE99zGlz+yKm5XCv830rt8O0=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Tests require a running MaryTTS server
+  doCheck = false;
+
+  pythonImportsCheck = [ "speak2mary" ];
+
+  meta = {
+    description = "Python wrapper for a running MaryTTS server";
+    homepage = "https://github.com/Poeschl/speak2mary";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index eb1c2e1057ee..fc147660992c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16865,6 +16865,8 @@ self: super: with self; {
 
   spdx-tools = callPackage ../development/python-modules/spdx-tools { };
 
+  speak2mary = callPackage ../development/python-modules/speak2mary { };
+
   speaklater = callPackage ../development/python-modules/speaklater { };
 
   speaklater3 = callPackage ../development/python-modules/speaklater3 { };
