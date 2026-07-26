From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.patchright: disable python metadata check
Date: Sun, 26 Jul 2026 08:37:15 +0000
Message-ID: <545878.patch.5bde6e23262d@nixpkgs.nixlore.dev>
In-Reply-To: <545878@nixpkgs.nixlore.dev>
References: <545878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545878/commits/5bde6e23262dcba64ebe23eb06670120ecbbccda
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the package installs to site-packages/patch_python_package.py,
which seems to not be understood by the new pythonMetadataCheckHook.
---
 pkgs/development/python-modules/patchright/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/patchright/default.nix b/pkgs/development/python-modules/patchright/default.nix
index f36176539867..f12a5bf288c0 100644
--- a/pkgs/development/python-modules/patchright/default.nix
+++ b/pkgs/development/python-modules/patchright/default.nix
@@ -31,6 +31,8 @@ buildPythonPackage (finalAttrs: {
   # Module has no tests
   doCheck = false;
 
+  dontCheckPythonMetadata = true;
+
   # pythonImportsCheck disabled: module attempts filesystem writes at import time
   pythonImportsCheck = [ ];
 
