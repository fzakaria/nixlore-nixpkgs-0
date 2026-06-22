From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xkbcommon: migrate to pyproject
Date: Mon, 22 Jun 2026 05:13:13 +0000
Message-ID: <534141.patch.efe31f4c5117@nixpkgs.nixlore.dev>
In-Reply-To: <534141@nixpkgs.nixlore.dev>
References: <534141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534141/commits/efe31f4c5117841c6506f3a6ec7adf3c68c8bf9d
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xkbcommon/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xkbcommon/default.nix b/pkgs/development/python-modules/xkbcommon/default.nix
index b5edf3cc2415..7267b29f7ea4 100644
--- a/pkgs/development/python-modules/xkbcommon/default.nix
+++ b/pkgs/development/python-modules/xkbcommon/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   python,
+  setuptools,
   cffi,
   pkg-config,
   libxkbcommon,
@@ -12,17 +13,19 @@
 buildPythonPackage rec {
   pname = "xkbcommon";
   version = "1.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-rBdICNv2HTXZ2oBL8zuqx0vG8r4MEIWUrpPHnNFd3DY=";
   };
 
+  build-system = [ setuptools ];
+
   nativeBuildInputs = [ pkg-config ];
   propagatedNativeBuildInputs = [ cffi ];
   buildInputs = [ libxkbcommon ];
-  propagatedBuildInputs = [ cffi ];
+  dependencies = [ cffi ];
   nativeCheckInputs = [ pytestCheckHook ];
 
   postBuild = ''
