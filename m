From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyorc: relax pybind11 to fix build
Date: Mon, 06 Oct 2025 12:36:09 +0000
Message-ID: <449121.patch.5dac2c0b5578@nixpkgs.nixlore.dev>
In-Reply-To: <449121@nixpkgs.nixlore.dev>
References: <449121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449121/commits/5dac2c0b5578e328697c3d691270ebd056aae2e1
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyorc/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/pyorc/default.nix b/pkgs/development/python-modules/pyorc/default.nix
index 6bf2936eb817..efbf3f9cdce9 100644
--- a/pkgs/development/python-modules/pyorc/default.nix
+++ b/pkgs/development/python-modules/pyorc/default.nix
@@ -22,6 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-2w3Qh6g+Yg+D10kTow9YR6B6FhQ+z2DvgDy5GtYxH4g=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        '"pybind11>2.6.0,<3.0"' \
+        '"pybind11>2.6.0"'
+  '';
+
   build-system = [
     pybind11
     setuptools
