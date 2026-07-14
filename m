From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.pyprobeplus: fix version metadata
Date: Tue, 14 Jul 2026 15:39:41 +0000
Message-ID: <541843.patch.6214bad005a3@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/6214bad005a3f1274fcf824ccd2fe995b97817d0
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyprobeplus/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pyprobeplus/default.nix b/pkgs/development/python-modules/pyprobeplus/default.nix
index 2e95175f44a3..33e7774f7a35 100644
--- a/pkgs/development/python-modules/pyprobeplus/default.nix
+++ b/pkgs/development/python-modules/pyprobeplus/default.nix
@@ -19,6 +19,11 @@ buildPythonPackage rec {
     hash = "sha256-CJbQs0xZHdXNPX71G1KrrHHV58gXaQsUHGcX9P8E+iY=";
   };
 
+  postPatch = ''
+    substituteInPlace pyprobeplus/__init__.py \
+      --replace-fail "1.0.1" "${version}"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [
