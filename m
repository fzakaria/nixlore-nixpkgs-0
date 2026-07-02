From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.zha: use pyprojectVersionPatchHook
Date: Thu, 02 Jul 2026 17:38:22 +0000
Message-ID: <537886.patch.7b4bb150cfa9@nixpkgs.nixlore.dev>
In-Reply-To: <537886@nixpkgs.nixlore.dev>
References: <537886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537886/commits/7b4bb150cfa93e66eba7af8d6742563f4b4f7773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zha/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zha/default.nix b/pkgs/development/python-modules/zha/default.nix
index 8dcea3a357d6..2b08a84c8f94 100644
--- a/pkgs/development/python-modules/zha/default.nix
+++ b/pkgs/development/python-modules/zha/default.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   freezegun,
   looptime,
+  pyprojectVersionPatchHook,
   pyserial,
   pyserial-asyncio-fast,
   pytest-asyncio_0,
@@ -37,10 +38,13 @@ buildPythonPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail '"setuptools-git-versioning<3"' "" \
-      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
+      --replace-fail '"setuptools-git-versioning<3"' ""
   '';
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     setuptools
   ];
