From: "daspk04" <dpratyush.k@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skorch: enable python 3.13
Date: Fri, 03 Apr 2026 15:10:25 +0000
Message-ID: <506321.patch.88d3181388ee@nixpkgs.nixlore.dev>
In-Reply-To: <506321@nixpkgs.nixlore.dev>
References: <506321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506321/commits/88d3181388ee37d764f759de9a91578abe7dccbe
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skorch/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/development/python-modules/skorch/default.nix b/pkgs/development/python-modules/skorch/default.nix
index 9801616ac5a8..63d6387d1ffd 100644
--- a/pkgs/development/python-modules/skorch/default.nix
+++ b/pkgs/development/python-modules/skorch/default.nix
@@ -17,7 +17,6 @@
   pytestCheckHook,
   safetensors,
   transformers,
-  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -32,10 +31,6 @@ buildPythonPackage rec {
     sha256 = "sha256-7cCtrLy80LUlo+og7F98bexDcLim3lY/MVa7HHYlsfE=";
   };
 
-  # AttributeError: 'NoneType' object has no attribute 'span' with Python 3.13
-  # https://github.com/skorch-dev/skorch/issues/1080
-  disabled = pythonAtLeast "3.13";
-
   build-system = [ setuptools ];
 
   dependencies = [
