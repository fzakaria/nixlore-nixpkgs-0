From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.cardimpose: add tkinter
Date: Mon, 16 Nov 2026 16:34:49 +0000
Message-ID: <589086.patch.5d433d4f16b1@nixpkgs.nixlore.dev>
In-Reply-To: <589086@nixpkgs.nixlore.dev>
References: <589086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589086/commits/5d433d4f16b1d6d896fb57a6ab3e4fdb01a629dc
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release of cardimpose adds a GUI, which uses tkinter.  Add
that as a dependency.  A quick test shows this has no significant impact
on the closure size, so I don't think it's worth creating a separate
package without the GUI to provide a smaller closure size for people who
are worried about unnecessary dependencies.
---
 pkgs/development/python-modules/cardimpose/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/cardimpose/default.nix b/pkgs/development/python-modules/cardimpose/default.nix
index 4ab084383a16..66049af88a5d 100644
--- a/pkgs/development/python-modules/cardimpose/default.nix
+++ b/pkgs/development/python-modules/cardimpose/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   setuptools,
   pymupdf,
+  tkinter,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "cardimpose";
@@ -20,7 +21,10 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  dependencies = [ pymupdf ];
+  dependencies = [
+    pymupdf
+    tkinter
+  ];
 
   pythonImportsCheck = [ "cardimpose" ];
 
