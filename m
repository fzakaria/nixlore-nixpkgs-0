From: "Luz" <luz666@daum.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnmplib: disable on python >=3.12
Date: Thu, 19 Feb 2026 22:36:57 +0000
Message-ID: <492283.patch.ac52392a1f68@nixpkgs.nixlore.dev>
In-Reply-To: <492283@nixpkgs.nixlore.dev>
References: <492283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492283/commits/ac52392a1f68f981cbb2bb32c57675ad8ddccba1
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysnmplib/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/pysnmplib/default.nix b/pkgs/development/python-modules/pysnmplib/default.nix
index 5a5f3fd2ca9c..71504f3706d2 100644
--- a/pkgs/development/python-modules/pysnmplib/default.nix
+++ b/pkgs/development/python-modules/pysnmplib/default.nix
@@ -6,6 +6,7 @@
   pycryptodomex,
   pysnmp-pyasn1,
   pysnmp-pysmi,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -13,6 +14,10 @@ buildPythonPackage rec {
   version = "5.0.24";
   pyproject = true;
 
+  # https://github.com/pysnmp/pysnmp/issues/83
+  # https://github.com/pysnmp/pysnmp/issues/56
+  disabled = pythonAtLeast "3.12";
+
   src = fetchFromGitHub {
     owner = "pysnmp";
     repo = "pysnmp";
