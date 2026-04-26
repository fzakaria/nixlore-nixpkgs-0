From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.unsloth: disable on Python 3.14
Date: Sun, 26 Apr 2026 16:41:33 +0000
Message-ID: <513735.patch.1d33f465f1ae@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/1d33f465f1aeadbca24b113123ee568eac2ebc4b
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
index 3f107752bb84..459853b018a0 100644
--- a/pkgs/development/python-modules/unsloth/default.nix
+++ b/pkgs/development/python-modules/unsloth/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -57,6 +58,8 @@ buildPythonPackage (finalAttrs: {
   version = "2026.4.5";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.15";
+
   # Tags on the GitHub repo don't match
   src = fetchPypi {
     pname = "unsloth";
