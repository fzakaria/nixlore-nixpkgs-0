From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.tkinter: expose tcl/tk in passthru
Date: Fri, 23 Oct 2026 03:41:53 +0000
Message-ID: <577646.patch.0e7ae9a18b07@nixpkgs.nixlore.dev>
In-Reply-To: <577646@nixpkgs.nixlore.dev>
References: <577646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577646/commits/0e7ae9a18b0751e0441240acb23ac61806dc6862
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter/default.nix b/pkgs/development/python-modules/tkinter/default.nix
index 78cf4fae1726..18aa72705dd5 100644
--- a/pkgs/development/python-modules/tkinter/default.nix
+++ b/pkgs/development/python-modules/tkinter/default.nix
@@ -127,6 +127,10 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "tkinter" ];
 
+  passthru = {
+    inherit tcl tk;
+  };
+
   meta = {
     # Based on first sentence from https://docs.python.org/3/library/tkinter.html
     description = "Standard Python interface to the Tcl/Tk GUI toolkit";
