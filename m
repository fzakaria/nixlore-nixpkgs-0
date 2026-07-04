From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.ttfautohint-py: remove outdated dependency to fix build
Date: Sat, 04 Jul 2026 07:18:37 +0000
Message-ID: <538318.patch.a415c1c20d84@nixpkgs.nixlore.dev>
In-Reply-To: <538318@nixpkgs.nixlore.dev>
References: <538318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538318/commits/a415c1c20d847a76c61305c731cfb1ff8786b430
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkg_resources was removed from the ttfautohint-py source code.
It started causing dependency conflicts because python3Packages.fs
depends on setuptools 80.
---
 pkgs/development/python-modules/ttfautohint-py/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/python-modules/ttfautohint-py/default.nix b/pkgs/development/python-modules/ttfautohint-py/default.nix
index 69c0b33a9eb4..adcf961c5745 100644
--- a/pkgs/development/python-modules/ttfautohint-py/default.nix
+++ b/pkgs/development/python-modules/ttfautohint-py/default.nix
@@ -36,10 +36,6 @@ buildPythonPackage rec {
     distutils
   ];
 
-  dependencies = [
-    setuptools # for pkg_resources
-  ];
-
   buildInputs = [ ttfautohint ];
 
   nativeCheckInputs = [
