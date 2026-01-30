From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python314Packages.pysiaalarm: modernize
Date: Fri, 30 Jan 2026 00:32:57 +0000
Message-ID: <485189.patch.f2ce847ca57c@nixpkgs.nixlore.dev>
In-Reply-To: <485189@nixpkgs.nixlore.dev>
References: <485189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485189/commits/f2ce847ca57c5645452b316c6d6803b237638833
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysiaalarm/default.nix     | 19 +++++++------------
 1 file changed, 7 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pysiaalarm/default.nix b/pkgs/development/python-modules/pysiaalarm/default.nix
index 54d8d569008b..21b9368f103d 100644
--- a/pkgs/development/python-modules/pysiaalarm/default.nix
+++ b/pkgs/development/python-modules/pysiaalarm/default.nix
@@ -5,38 +5,33 @@
   dataclasses-json,
   pycryptodome,
   setuptools-scm,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytest-cases,
   pytest-cov-stub,
   pytestCheckHook,
   pytz,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pysiaalarm";
   version = "3.2.2";
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-9icZnEpSaezVj9EH5s1u2mB2h9jP/oZcpkVE0WFM4W8=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.cfg \
-      --replace "==" ">="
-  '';
-
   build-system = [ setuptools-scm ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     dataclasses-json
     pycryptodome
     pytz
   ];
 
   nativeCheckInputs = [
-    pytest-asyncio_0
+    pytest-asyncio
     pytest-cases
     pytest-cov-stub
     pytestCheckHook
@@ -50,8 +45,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python package for creating a client that talks with SIA-based alarm systems";
     homepage = "https://github.com/eavanvalkenburg/pysiaalarm";
-    changelog = "https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v${version}";
+    changelog = "https://github.com/eavanvalkenburg/pysiaalarm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
