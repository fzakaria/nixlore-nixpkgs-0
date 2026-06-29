From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.blinkpy: 0.25.6 -> 0.25.7
Date: Mon, 29 Jun 2026 15:40:27 +0000
Message-ID: <536707.patch.126a01503e35@nixpkgs.nixlore.dev>
In-Reply-To: <536707@nixpkgs.nixlore.dev>
References: <536707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536707/commits/126a01503e35b1d7ed779a8d49ea5a47524c836b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fronzbot/blinkpy/compare/v0.25.6...v0.25.7

Changelog: https://github.com/fronzbot/blinkpy/releases/tag/v0.25.7
---
 pkgs/development/python-modules/blinkpy/default.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
index 0f9a6383ac50..84823bd41ee5 100644
--- a/pkgs/development/python-modules/blinkpy/default.nix
+++ b/pkgs/development/python-modules/blinkpy/default.nix
@@ -15,24 +15,29 @@
 
 buildPythonPackage rec {
   pname = "blinkpy";
-  version = "0.25.6";
+  version = "0.25.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fronzbot";
     repo = "blinkpy";
     tag = "v${version}";
-    hash = "sha256-OAa5sYuFGsxiS5r+v69dnXCQs7rmAFAHbmNXm3S6cgY=";
+    hash = "sha256-/GaSnovF6IwIKdbQ4bTqXI/lZERa2DhbLalOO+ZYXEY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "wheel>=0.40,<0.47" wheel \
-      --replace-fail "setuptools>=68,<81" setuptools
+      --replace-fail "wheel>=0.40,<0.48" wheel \
+      --replace-fail "setuptools>=68,<83" setuptools
   '';
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "aiohttp"
+    "requests"
+  ];
+
   dependencies = [
     aiofiles
     aiohttp
