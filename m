From: "dz" <dzmitry@lahoda.pro>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.unsloth-zoo: disable on Python 3.14
Date: Sun, 26 Apr 2026 16:41:32 +0000
Message-ID: <513735.patch.dd99598643dc@nixpkgs.nixlore.dev>
In-Reply-To: <513735@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735/commits/dd99598643dcc5c5f85e407c5bf160aacbd72b51
X-GitHub-Login: dzmitry-lahoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/unsloth-zoo/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 016b7b155ff3..45da970f307b 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  pythonAtLeast,
 
   # build-system
   setuptools,
@@ -42,6 +43,8 @@ buildPythonPackage (finalAttrs: {
   version = "2026.4.7";
   pyproject = true;
 
+  disabled = pythonAtLeast "3.15";
+
   # no tags on GitHub
   src = fetchPypi {
     pname = "unsloth_zoo";
