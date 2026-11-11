From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amaranth-boards: 0-unstable-2025-08-28 -> 0-unstable-2026-08-13
Date: Wed, 11 Nov 2026 09:28:27 +0000
Message-ID: <586633.patch.550ea83c6757@nixpkgs.nixlore.dev>
In-Reply-To: <586633@nixpkgs.nixlore.dev>
References: <586633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586633/commits/550ea83c6757a418cfc5d9ebaef581be810ecb69
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixpkgs-ctl.kamadorueda.com/ showed me the update bot error
---
 .../python-modules/amaranth-boards/default.nix            | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth-boards/default.nix b/pkgs/development/python-modules/amaranth-boards/default.nix
index 9e96b9100d74..b2054b2dbc1f 100644
--- a/pkgs/development/python-modules/amaranth-boards/default.nix
+++ b/pkgs/development/python-modules/amaranth-boards/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "amaranth-boards";
-  version = "0-unstable-2025-08-28";
+  version = "0-unstable-2026-08-13";
   pyproject = true;
   # from `pdm show`
   realVersion =
@@ -22,10 +22,10 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth-boards";
-    rev = "7e24efe2f6e95afddd0c1b56f1a9423c48caa472";
+    rev = "f270d210e36b0787d62db77176c7b0e8032178d3";
     # these files change depending on git branch status
     postFetch = "rm -f $out/.git_archival.txt $out/.gitattributes";
-    hash = "sha256-NkeSFmbiu5XtUEv/IfaY0P72SVH82HmERfPAHqIY+z8=";
+    hash = "sha256-AeHydgyEm0kl6Z12Hvc8b2kwSKp5dNbZlDwZXLN78v4=";
   };
 
   build-system = [ pdm-backend ];
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   # no tests
   doCheck = false;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { hardcodeZeroVersion = true; };
 
   meta = {
     description = "Board definitions for Amaranth HDL";
