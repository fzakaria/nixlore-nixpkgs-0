From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aiomysql: cleanup, fix
Date: Sat, 08 Aug 2026 23:56:40 +0000
Message-ID: <550649.patch.420dfdd437ee@nixpkgs.nixlore.dev>
In-Reply-To: <550649@nixpkgs.nixlore.dev>
References: <550649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550649/commits/420dfdd437eeede76a4462b0f390216dca324321
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiomysql/default.nix       | 27 +++++++++++++------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/aiomysql/default.nix b/pkgs/development/python-modules/aiomysql/default.nix
index 4ebe6774a72d..57ec0b009e41 100644
--- a/pkgs/development/python-modules/aiomysql/default.nix
+++ b/pkgs/development/python-modules/aiomysql/default.nix
@@ -2,31 +2,41 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pymysql,
+
+  # build-system
   setuptools,
   setuptools-scm,
-  wheel,
+
+  # dependencies
+  pymysql,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "aiomysql";
   version = "0.3.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "aiomysql";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DBNLmroR1W/gsYtW0iGNpki6EYUq6MyHI2pCRdyapU4=";
   };
 
-  nativeBuildInputs = [
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "setuptools_scm[toml] >= 7, < 10" \
+        "setuptools_scm[toml]"
+  '';
+
+  build-system = [
     setuptools
     setuptools-scm
-    wheel
   ];
 
-  propagatedBuildInputs = [ pymysql ];
+  dependencies = [ pymysql ];
 
   # Tests require MySQL database
   doCheck = false;
@@ -36,7 +46,8 @@ buildPythonPackage rec {
   meta = {
     description = "MySQL driver for asyncio";
     homepage = "https://github.com/aio-libs/aiomysql";
+    changelog = "https://github.com/aio-libs/aiomysql/blob/${finalAttrs.src.rev}/CHANGES.txt";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
