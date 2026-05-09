From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python314Packages.pyobjc-framework-WebKit: share source with pyobjc-core
Date: Sat, 09 May 2026 02:13:42 +0000
Message-ID: <518248.patch.7f6ba77d871c@nixpkgs.nixlore.dev>
In-Reply-To: <518248@nixpkgs.nixlore.dev>
References: <518248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518248/commits/7f6ba77d871c022f97cfdaf234309127fdf07775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyobjc-framework-WebKit/default.nix   | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
index 9e466395e469..4f76fab4ca81 100644
--- a/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
+++ b/pkgs/development/python-modules/pyobjc-framework-WebKit/default.nix
@@ -1,6 +1,5 @@
 {
   buildPythonPackage,
-  fetchFromGitHub,
   setuptools,
   darwin,
   pyobjc-core,
@@ -10,15 +9,9 @@
 
 buildPythonPackage rec {
   pname = "pyobjc-framework-WebKit";
-  version = "11.1";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "ronaldoussoren";
-    repo = "pyobjc";
-    tag = "v${version}";
-    hash = "sha256-2qPGJ/1hXf3k8AqVLr02fVIM9ziVG9NMrm3hN1de1Us=";
-  };
+  inherit (pyobjc-core) version src;
 
   sourceRoot = "${src.name}/pyobjc-framework-WebKit";
 
