From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.ml-dtypes: relax setuptools constraint
Date: Sat, 13 Dec 2025 22:11:23 +0000
Message-ID: <470554.patch.b4b62bbe24b2@nixpkgs.nixlore.dev>
In-Reply-To: <470554@nixpkgs.nixlore.dev>
References: <470554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470554/commits/b4b62bbe24b2673f5c932a9040c42f7ab6ee792e
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ml-dtypes/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index 5a6c426b2921..fb7f135e6462 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -30,6 +30,11 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools~=" "setuptools>="
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ numpy ];
