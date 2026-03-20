From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-store: fix build
Date: Fri, 20 Mar 2026 00:37:28 +0000
Message-ID: <501479.patch.e153efbb3cba@nixpkgs.nixlore.dev>
In-Reply-To: <501479@nixpkgs.nixlore.dev>
References: <501479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501479/commits/e153efbb3cba05e1ed14b14664b46df6dac8ebdf
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ds-store/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-store/default.nix b/pkgs/development/python-modules/ds-store/default.nix
index 26a525c98cc0..e98e3f479cc3 100644
--- a/pkgs/development/python-modules/ds-store/default.nix
+++ b/pkgs/development/python-modules/ds-store/default.nix
@@ -19,9 +19,14 @@ buildPythonPackage rec {
     hash = "sha256-UqBZ6w9y+eOQ+OdhXJReT4GwaxEbrGFvmUQMrNyBdjU=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "setuptools==80.9.0" "setuptools"
+  '';
 
-  propagatedBuildInputs = [ mac-alias ];
+  build-system = [ setuptools ];
+
+  dependencies = [ mac-alias ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
