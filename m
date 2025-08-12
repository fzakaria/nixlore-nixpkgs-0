From: "sh4k0" <carlofedep@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] added dependencies as requested in revision
Date: Tue, 12 Aug 2025 19:58:27 +0000
Message-ID: <433184.patch.0413834243a2@nixpkgs.nixlore.dev>
In-Reply-To: <433184@nixpkgs.nixlore.dev>
References: <433184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433184/commits/0413834243a2131f10b4217064349e6713005fc6
X-GitHub-Login: sh4k095
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matscipy/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matscipy/default.nix b/pkgs/development/python-modules/matscipy/default.nix
index 2b94b365aaab..62de109af392 100644
--- a/pkgs/development/python-modules/matscipy/default.nix
+++ b/pkgs/development/python-modules/matscipy/default.nix
@@ -4,6 +4,14 @@
   buildPythonPackage,
   pythonOlder,
   setuptools,
+  meson,
+  meson-python,
+  ninja,
+  cython,
+  numpy,
+  scipy,
+  ase,
+  packaging,
 }:
 
 buildPythonPackage rec {
@@ -26,7 +34,7 @@ buildPythonPackage rec {
     hash = "sha256-mVN+9PTwEMD24KV3Eyp0Jq4vgA1Zs+jThdEbVcfs6pw=";
   };
 
-  dependencies = with pkgs.python312Packages; [
+  dependencies = [
     numpy #>=1.16.0, <2.0.0
     scipy #>+1.2.3
     ase #>=3.23.0
