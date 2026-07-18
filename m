From: "Dima" <uzhdimka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rfcat: disable for python >= 3.13
Date: Sat, 18 Jul 2026 09:26:46 +0000
Message-ID: <543171.patch.344f2c8189fd@nixpkgs.nixlore.dev>
In-Reply-To: <543171@nixpkgs.nixlore.dev>
References: <543171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543171/commits/344f2c8189fd30571f5749760f3e9ef8561bfdcc
X-GitHub-Login: dimkauzh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rfcat/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/rfcat/default.nix b/pkgs/development/python-modules/rfcat/default.nix
index 689706172c31..2bd974f95d9b 100644
--- a/pkgs/development/python-modules/rfcat/default.nix
+++ b/pkgs/development/python-modules/rfcat/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
   future,
   ipython,
   numpy,
@@ -17,6 +18,8 @@ buildPythonPackage rec {
   version = "2.0.1";
   format = "setuptools";
 
+  disabled = pythonAtLeast "3.13"; # rfcat only supports up to python312 due to the limitation of future-1.0.0
+
   src = fetchFromGitHub {
     owner = "atlas0fd00m";
     repo = "rfcat";
