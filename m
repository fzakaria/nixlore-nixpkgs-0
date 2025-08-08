From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pynvml: relax nvidia-ml-py dependency
Date: Fri, 08 Aug 2025 00:38:56 +0000
Message-ID: <431894.patch.d20b9913fc08@nixpkgs.nixlore.dev>
In-Reply-To: <431894@nixpkgs.nixlore.dev>
References: <431894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431894/commits/d20b9913fc0837eb320c018f9e12658f2c7f95b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynvml/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/pynvml/default.nix b/pkgs/development/python-modules/pynvml/default.nix
index 7de3a041ef1e..5eca69d7e46e 100644
--- a/pkgs/development/python-modules/pynvml/default.nix
+++ b/pkgs/development/python-modules/pynvml/default.nix
@@ -25,6 +25,10 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "nvidia-ml-py"
+  ];
+
   dependencies = [ nvidia-ml-py ];
 
   pythonImportsCheck = [
