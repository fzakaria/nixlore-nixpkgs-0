From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] python3Packages.tkinter-gl: add updateScript
Date: Mon, 05 Jan 2026 23:19:04 +0000
Message-ID: <477313.patch.623dbeed8b8f@nixpkgs.nixlore.dev>
In-Reply-To: <477313@nixpkgs.nixlore.dev>
References: <477313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477313/commits/623dbeed8b8f7fb49778e00d80eded3bbd95eec1
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tkinter-gl/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
index a93398094380..14bc74925810 100644
--- a/pkgs/development/python-modules/tkinter-gl/default.nix
+++ b/pkgs/development/python-modules/tkinter-gl/default.nix
@@ -7,6 +7,7 @@
   setuptools-scm,
   tkgl,
   tkinter,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
@@ -48,6 +49,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tkinter_gl" ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "v(.*)_as_released"
+    ];
+  };
+
   meta = {
     description = "Base class for GL rendering surfaces in tkinter";
     changelog = "https://github.com/3-manifolds/tkinter_gl/releases/tag/${src.tag}";
