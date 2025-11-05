From: "n3rdium" <n3rdium@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.pyfastnoisesimd: init at 0.4.2
Date: Wed, 05 Nov 2025 16:03:56 +0000
Message-ID: <458858.patch.8addd3b177a1@nixpkgs.nixlore.dev>
In-Reply-To: <458858@nixpkgs.nixlore.dev>
References: <458858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458858/commits/8addd3b177a1912a9bf298249caac0a9fb772112
X-GitHub-Login: N3RDIUM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyfastnoisesimd/default.nix               | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyfastnoisesimd/default.nix

diff --git a/pkgs/development/python-modules/pyfastnoisesimd/default.nix b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
new file mode 100644
index 000000000000..fafbef4bc035
--- /dev/null
+++ b/pkgs/development/python-modules/pyfastnoisesimd/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, numpy
+}:
+
+buildPythonPackage rec {
+  pname = "pyfastnoisesimd";
+  version = "0.4.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-S6KCepnp20w4LxVB5gOnUmtzbGJ1Xs982PSQr6XBAW0";
+  };
+
+  format = "setuptools";
+  propagatedBuildInputs = [ numpy ];
+
+  meta = with lib; {
+    description = "Python module wrapping C++ FastNoiseSIMD";
+    homepage = "https://github.com/robbmcleod/pyfastnoisesimd";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ n3rdium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6a68cb79f7af..ac550a8efa13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13369,6 +13369,8 @@ self: super: with self; {
 
   pyfakewebcam = callPackage ../development/python-modules/pyfakewebcam { };
 
+  pyfastnoisesimd = callPackage ../development/python-modules/pyfastnoisesimd { };
+
   pyfatfs = callPackage ../development/python-modules/pyfatfs { };
 
   pyfcm = callPackage ../development/python-modules/pyfcm { };
