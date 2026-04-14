From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.h5py: inherit hdf5 in passthru
Date: Tue, 14 Apr 2026 09:05:01 +0000
Message-ID: <509866.patch.042538d5cf0b@nixpkgs.nixlore.dev>
In-Reply-To: <509866@nixpkgs.nixlore.dev>
References: <509866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509866/commits/042538d5cf0b9fd1fd2e1ac0c665331fe1074abe
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/h5py/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
index b0ab2fc32af4..0adb77a037ef 100644
--- a/pkgs/development/python-modules/h5py/default.nix
+++ b/pkgs/development/python-modules/h5py/default.nix
@@ -79,6 +79,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "h5py" ];
 
+  passthru = {
+    # To evaluate more easily *Support flags of it from within Python Packages.
+    inherit hdf5;
+  };
+
   meta = {
     changelog = "https://github.com/h5py/h5py/blob/${version}/docs/whatsnew/${lib.versions.majorMinor version}.rst";
     description = "Pythonic interface to the HDF5 binary data format";
