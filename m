From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gi-docgen: fix build with structuredAttrs
Date: Tue, 16 Dec 2025 22:21:14 +0000
Message-ID: <471476.patch.4388d2d0ce8c@nixpkgs.nixlore.dev>
In-Reply-To: <471476@nixpkgs.nixlore.dev>
References: <471476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471476/commits/4388d2d0ce8c02a49534c19b68117ce099041652
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And add versionCheckHook to prevent regressions.
Without this change, the version check fails with "ModuleNotFoundError: No module named 'markdown'"
because the wrapper is not set up correctly.

mk-python-derivation.nix also marks pythonPath as "DEPRECATED: use propagatedBuildInputs"
---
 pkgs/by-name/gi/gi-docgen/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
index b2f0d0ae8aef..841c92590d75 100644
--- a/pkgs/by-name/gi/gi-docgen/package.nix
+++ b/pkgs/by-name/gi/gi-docgen/package.nix
@@ -5,6 +5,7 @@
   ninja,
   python3,
   gnome,
+  versionCheckHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -27,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     ninja
   ];
 
-  pythonPath = with python3.pkgs; [
+  propagatedBuildInputs = with python3.pkgs; [
     jinja2
     markdown
     markupsafe
@@ -36,7 +37,12 @@ python3.pkgs.buildPythonApplication rec {
     typogrify
   ];
 
-  doCheck = false; # no tests
+  # For Python this must be placed in nativeCheckInputs instead of nativeInstallCheckInputs
+  # https://github.com/nixos/nixpkgs/issues/420531
+  nativeCheckInputs = [ versionCheckHook ];
+  # doCheck = false; # no tests - restore this after versionCheckHook can be moved
+
+  __structuredAttrs = true;
 
   postFixup = ''
     # Do not propagate Python
