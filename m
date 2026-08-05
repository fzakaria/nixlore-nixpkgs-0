From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python3Packages.blinkpy: 0.25.7 -> 0.25.9
Date: Wed, 05 Aug 2026 17:37:20 +0000
Message-ID: <549606.patch.dafd7ca6ff1d@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/dafd7ca6ff1d69f4a259f82e0c7beaec325dfc69
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fronzbot/blinkpy/releases/tag/v0.25.9
---
 pkgs/development/python-modules/blinkpy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/blinkpy/default.nix b/pkgs/development/python-modules/blinkpy/default.nix
index 428053437f7d..d5f6bae0a912 100644
--- a/pkgs/development/python-modules/blinkpy/default.nix
+++ b/pkgs/development/python-modules/blinkpy/default.nix
@@ -15,20 +15,20 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "blinkpy";
-  version = "0.25.7";
+  version = "0.25.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fronzbot";
     repo = "blinkpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/GaSnovF6IwIKdbQ4bTqXI/lZERa2DhbLalOO+ZYXEY=";
+    hash = "sha256-D85AXTvpIZhWhY6wZefe7tcdk9RJrYdBM1hdyN0Vsas=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "wheel>=0.40,<0.48" wheel \
-      --replace-fail "setuptools>=68,<83" setuptools
+      --replace-fail "setuptools>=68,<84" setuptools
   '';
 
   build-system = [ setuptools ];
