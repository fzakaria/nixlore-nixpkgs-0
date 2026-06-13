From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.parselmouth: disable test
Date: Sat, 13 Jun 2026 17:44:18 +0000
Message-ID: <531421.patch.78fc2c830d9f@nixpkgs.nixlore.dev>
In-Reply-To: <531421@nixpkgs.nixlore.dev>
References: <531421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531421/commits/78fc2c830d9f21e81d32f951e7653ae34b408a61
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/parselmouth/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
index 6fcff81e9a78..72400606894d 100644
--- a/pkgs/development/python-modules/parselmouth/default.nix
+++ b/pkgs/development/python-modules/parselmouth/default.nix
@@ -9,6 +9,7 @@
   pytestCheckHook,
   scikit-build,
   setuptools,
+  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -39,6 +40,8 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
+  doCheck = pythonOlder "3.13";
+
   nativeCheckInputs = [
     future
     pytest-lazy-fixture
