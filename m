From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.matplotlib: disable Tk on Python 3.11
Date: Sat, 11 Oct 2025 03:35:54 +0000
Message-ID: <450886.patch.22412a6ab044@nixpkgs.nixlore.dev>
In-Reply-To: <450886@nixpkgs.nixlore.dev>
References: <450886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450886/commits/22412a6ab0448c78663d60277cc0a47a3f1987f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tkinter package fails to build on Python 3.11.
---
 pkgs/development/python-modules/matplotlib/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index 4c23466b9880..926dd2467971 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -4,6 +4,7 @@
   fetchPypi,
   buildPythonPackage,
   isPyPy,
+  pythonAtLeast,
   pythonOlder,
 
   # build-system
@@ -52,7 +53,8 @@
 
   # Tk
   # Darwin has its own "MacOSX" backend, PyPy has tkagg backend and does not support tkinter
-  enableTk ? (!stdenv.hostPlatform.isDarwin && !isPyPy),
+  # tkinter fails to build on Python 3.11
+  enableTk ? (!stdenv.hostPlatform.isDarwin && !isPyPy && pythonAtLeast "3.12"),
   tkinter,
 
   # Qt
