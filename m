From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] python3Packges.pyairports: remove due to missing src
Date: Sun, 14 Dec 2025 16:01:10 +0000
Message-ID: <470777.patch.a92ed975d7e2@nixpkgs.nixlore.dev>
In-Reply-To: <470777@nixpkgs.nixlore.dev>
References: <470777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470777/commits/a92ed975d7e2529845f808739f0175460f02b35c
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyairports/default.nix     | 29 -------------------
 pkgs/top-level/python-packages.nix            |  2 --
 2 files changed, 31 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyairports/default.nix

diff --git a/pkgs/development/python-modules/pyairports/default.nix b/pkgs/development/python-modules/pyairports/default.nix
deleted file mode 100644
index d84e10fb1cba..000000000000
--- a/pkgs/development/python-modules/pyairports/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyairports";
-  version = "2.1.1";
-  pyproject = true;
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-PWCnJ/zk2oG5xjk+qK4LM9Z7N+zjRN/8hj90njrWK80=";
-  };
-
-  build-system = [ setuptools ];
-
-  doCheck = false;
-
-  pythonImportsCheck = [ "pyairports" ];
-
-  meta = {
-    description = "Package which enables airport lookup by 3-letter IATA code";
-    homepage = "https://github.com/ozeliger/pyairports";
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ac8cf73dc00c..ad933c4f718a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12869,8 +12869,6 @@ self: super: with self; {
 
   pyairobotrest = callPackage ../development/python-modules/pyairobotrest { };
 
-  pyairports = callPackage ../development/python-modules/pyairports { };
-
   pyairtable = callPackage ../development/python-modules/pyairtable { };
 
   pyairvisual = callPackage ../development/python-modules/pyairvisual { };
