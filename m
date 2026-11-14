From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pymediainfo: build from source
Date: Sat, 14 Nov 2026 09:48:14 +0000
Message-ID: <588048.patch.b54c46fc4be8@nixpkgs.nixlore.dev>
In-Reply-To: <588048@nixpkgs.nixlore.dev>
References: <588048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588048/commits/b54c46fc4be8e43b3fd25ec6a1b0a95dcc3ff4e6
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pymediainfo/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pymediainfo/default.nix b/pkgs/development/python-modules/pymediainfo/default.nix
index 1e8078559c99..a329040dd7f6 100644
--- a/pkgs/development/python-modules/pymediainfo/default.nix
+++ b/pkgs/development/python-modules/pymediainfo/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchPypi,
+  fetchFromGitHub,
   buildPythonPackage,
   libmediainfo,
   pdm-backend,
@@ -13,9 +13,11 @@ buildPythonPackage (finalAttrs: {
   version = "7.0.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-DV31nsxhXiTFbzA7j2UVecasyrcmVxXl1CkYbXuiFRQ=";
+  src = fetchFromGitHub {
+    owner = "sbraz";
+    repo = "pymediainfo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-DWw/UUXP8DsaulNX1SrKUEptMR52q1QJRf5xlSP2heg=";
   };
 
   postPatch = ''
