From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.statmake: fix build
Date: Mon, 18 Aug 2025 18:00:26 +0000
Message-ID: <434777.patch.a8d21b3821a8@nixpkgs.nixlore.dev>
In-Reply-To: <434777@nixpkgs.nixlore.dev>
References: <434777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434777/commits/a8d21b3821a8363f078ad15d1d0efed0ce81e760
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/statmake/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/statmake/default.nix b/pkgs/development/python-modules/statmake/default.nix
index 1dbb09f0d5f4..d75c9c3727b3 100644
--- a/pkgs/development/python-modules/statmake/default.nix
+++ b/pkgs/development/python-modules/statmake/default.nix
@@ -13,6 +13,8 @@
   pythonOlder,
   ufo2ft,
   ufolib2,
+  hatchling,
+  hatch-vcs,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +31,11 @@ buildPythonPackage rec {
     hash = "sha256-UqL3l27Icu5DoVvFYctbOF7gvKvVV6hK1R5A1y9SYkU=";
   };
 
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
   nativeBuildInputs = [ poetry-core ];
 
   propagatedBuildInputs = [
