From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.simple-dftd3: fix installation of parameter file
Date: Mon, 06 Oct 2025 13:50:36 +0000
Message-ID: <449145.patch.9f622b733518@nixpkgs.nixlore.dev>
In-Reply-To: <449145@nixpkgs.nixlore.dev>
References: <449145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449145/commits/9f622b7335181002deee8ca65f19158bfe163c7a
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/simple-dftd3/python.nix         | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
index 9d10d8e2649e..eb8b5a43d68c 100644
--- a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
+++ b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
@@ -1,5 +1,6 @@
 {
   buildPythonPackage,
+  python,
   simple-dftd3,
   cffi,
   numpy,
@@ -44,4 +45,14 @@ buildPythonPackage {
   preCheck = ''
     find . -name "_libdftd3*" -exec cp {} ./dftd3/. \;
   '';
+
+  pythonImportsCheck = [ "dftd3" ];
+  doCheck = true;
+
+  # Parameters need to be present in the python site packages directory, but they
+  # are originally only present in the fortran package. This is a consequence of
+  # building the python bindings separately from the fortran library.
+  postInstall = ''
+    ln -s ${simple-dftd3}/share/s-dftd3/parameters.toml $out/${python.sitePackages}/dftd3/.
+  '';
 }
