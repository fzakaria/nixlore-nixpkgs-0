From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/16] python3Packages.hypothesis: drop docs
Date: Sun, 18 Jan 2026 01:18:05 +0000
Message-ID: <481193.patch.ae4f627a9282@nixpkgs.nixlore.dev>
In-Reply-To: <481193@nixpkgs.nixlore.dev>
References: <481193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481193/commits/ae4f627a92822fd14c127e039a89da3e84b88e26
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were in passthru to save on dependencies, but that means they don't
get built anymore, so in hindsight they haven't been maintained for a
long time now.

The way forward is to Use https://hypothesis.readthedocs.io/en/latest/
instead.
---
 .../python-modules/hypothesis/default.nix     | 30 -------------------
 1 file changed, 30 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 4d717c1bde13..308beef19694 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -10,15 +10,9 @@
   doCheck ? true,
   pytestCheckHook,
   pytest-xdist,
-  python,
   sortedcontainers,
-  stdenv,
   pythonAtLeast,
   pythonOlder,
-  sphinxHook,
-  sphinx-rtd-theme,
-  sphinx-hoverxref,
-  sphinx-codeautolink,
   tzdata,
 }:
 
@@ -140,30 +134,6 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "hypothesis" ];
 
-  passthru = {
-    doc = stdenv.mkDerivation {
-      # Forge look and feel of multi-output derivation as best as we can.
-      #
-      # Using 'outputs = [ "doc" ];' breaks a lot of assumptions.
-      pname = "${pname}-doc";
-      inherit src version;
-
-      postInstallSphinx = ''
-        mv $out/share/doc/* $out/share/doc/python$pythonVersion-$pname-$version
-      '';
-
-      nativeBuildInputs = [
-        sphinxHook
-        sphinx-rtd-theme
-        sphinx-hoverxref
-        sphinx-codeautolink
-      ];
-
-      inherit (python) pythonVersion;
-      inherit meta;
-    };
-  };
-
   meta = {
     description = "Library for property based testing";
     mainProgram = "hypothesis";
