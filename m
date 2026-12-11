From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyaprilaire: disable on python 3.13
Date: Fri, 11 Dec 2026 04:12:51 +0000
Message-ID: <600618.patch.777adf3873c2@nixpkgs.nixlore.dev>
In-Reply-To: <600618@nixpkgs.nixlore.dev>
References: <600618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600618/commits/777adf3873c203c7346a38913c874ec6f909a7ce
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyaprilaire/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/pyaprilaire/default.nix b/pkgs/development/python-modules/pyaprilaire/default.nix
index ada2ff69f2de..8ca414fad2b4 100644
--- a/pkgs/development/python-modules/pyaprilaire/default.nix
+++ b/pkgs/development/python-modules/pyaprilaire/default.nix
@@ -5,6 +5,7 @@
   pytestCheckHook,
   crc,
   setuptools,
+  pythonOlder,
   pytest-asyncio_0,
 }:
 
@@ -13,6 +14,8 @@ buildPythonPackage rec {
   version = "0.10.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "chamberlain2007";
     repo = "pyaprilaire";
