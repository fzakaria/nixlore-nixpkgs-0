From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.pyvis: patch version in pyvis/_version.py
Date: Wed, 17 Jun 2026 20:51:41 +0000
Message-ID: <532778.patch.b5e21ce95d23@nixpkgs.nixlore.dev>
In-Reply-To: <532778@nixpkgs.nixlore.dev>
References: <532778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532778/commits/b5e21ce95d236be0c327ba31ef3c642128a08177
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvis/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyvis/default.nix b/pkgs/development/python-modules/pyvis/default.nix
index 0a63b6be4062..ea70d09908fd 100644
--- a/pkgs/development/python-modules/pyvis/default.nix
+++ b/pkgs/development/python-modules/pyvis/default.nix
@@ -23,6 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-eo9Mk2c0hrBarCrzwmkXha3Qt4Bl1qR7Lhl9EkUx96E=";
   };
 
+  postPatch = ''
+    substituteInPlace pyvis/_version.py \
+      --replace-fail "__version__ = '0.2.0'" "__version__ = '${version}'"
+  '';
+
   nativeBuildInputs = [ setuptools ];
 
   dependencies = [
