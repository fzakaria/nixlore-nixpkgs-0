From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.backports-zstd: use finalAttrs
Date: Mon, 12 Oct 2026 23:00:43 +0000
Message-ID: <573411.patch.046ea6c7ec02@nixpkgs.nixlore.dev>
In-Reply-To: <573411@nixpkgs.nixlore.dev>
References: <573411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573411/commits/046ea6c7ec02e5ccd3006336a0008a1c80990fed
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/backports-zstd/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/backports-zstd/default.nix b/pkgs/development/python-modules/backports-zstd/default.nix
index 0fe68099c88f..3ca752600804 100644
--- a/pkgs/development/python-modules/backports-zstd/default.nix
+++ b/pkgs/development/python-modules/backports-zstd/default.nix
@@ -7,7 +7,7 @@
   zstd,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "backports-zstd";
   version = "1.8.0";
   pyproject = true;
@@ -15,7 +15,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "rogdham";
     repo = "backports.zstd";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
     postFetch = ''
       rm -r "$out/src/c/zstd"
@@ -52,10 +52,10 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/rogdham/backports.zstd/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/rogdham/backports.zstd/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Backport of compression.zstd";
     homepage = "https://github.com/rogdham/backports.zstd";
     license = lib.licenses.psfl;
     maintainers = [ lib.maintainers.dotlambda ];
   };
-}
+})
