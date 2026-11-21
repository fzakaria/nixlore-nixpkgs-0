From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.strawberry-graphql: 0.319.0 -> 0.341.2
Date: Sat, 21 Nov 2026 22:09:14 +0000
Message-ID: <591501.patch.7eadd0d2616b@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/7eadd0d2616b022fa280732d06c2563b04702d93
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/strawberry-graphql/strawberry/blob/0.341.2/CHANGELOG.md
---
 .../python-modules/strawberry-graphql/default.nix        | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/strawberry-graphql/default.nix b/pkgs/development/python-modules/strawberry-graphql/default.nix
index 3bb60345bee4..a85aa29210ed 100644
--- a/pkgs/development/python-modules/strawberry-graphql/default.nix
+++ b/pkgs/development/python-modules/strawberry-graphql/default.nix
@@ -23,9 +23,9 @@
   pydantic,
   pygments,
   pyinstrument,
-  pyprojectVersionPatchHook,
   pytest-aiohttp,
   pytest-asyncio,
+  pytest-codspeed,
   pytest-django,
   pytest-emoji,
   pytest-flask,
@@ -46,14 +46,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "strawberry-graphql";
-  version = "0.319.0";
+  version = "0.341.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strawberry-graphql";
     repo = "strawberry";
     tag = finalAttrs.version;
-    hash = "sha256-7mbinSIb0AhqMggaziiLCZQBJ0i2G6Dq0ZjGVnFLDiY=";
+    hash = "sha256-t6c9/dGCX2K7uybrHsIaRVP06KXeKHeMtrGNO+9uovA=";
   };
 
   postPatch = ''
@@ -63,8 +63,6 @@ buildPythonPackage (finalAttrs: {
       --replace-fail "--emoji" ""
   '';
 
-  nativeBuildInputs = [ pyprojectVersionPatchHook ];
-
   build-system = [ uv-build ];
 
   dependencies = [
@@ -139,6 +137,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     inline-snapshot
     pytest-asyncio
+    pytest-codspeed
     pytest-emoji
     pytest-mock
     pytest-snapshot
