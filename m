From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] python3Packages.llm: 0.35 -> 0.37.1
Date: Wed, 11 Nov 2026 00:14:08 +0000
Message-ID: <586490.patch.a5d5c99b1f54@nixpkgs.nixlore.dev>
In-Reply-To: <586490@nixpkgs.nixlore.dev>
References: <586490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586490/commits/a5d5c99b1f54be1d05819a9265200f4863addc11
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index bd0f7f3b76cd..732f00c4c2ed 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -6,6 +6,7 @@
   fetchFromGitHub,
   pytestCheckHook,
   setuptools,
+  click,
   click-default-group,
   condense-json,
   httpx2,
@@ -25,6 +26,7 @@
   pytest-recording,
   sqlite-utils,
   syrupy,
+  typing-extensions,
   llm-echo,
 }:
 let
@@ -164,7 +166,7 @@ let
   );
   llm = buildPythonPackage (finalAttrs: {
     pname = "llm";
-    version = "0.35";
+    version = "0.37.1";
     pyproject = true;
 
     build-system = [ setuptools ];
@@ -173,7 +175,7 @@ let
       owner = "simonw";
       repo = "llm";
       tag = finalAttrs.version;
-      hash = "sha256-vaoNxU1KIuT7EV9uiCAA7JamtwExONPlnmjioDE3wH8=";
+      hash = "sha256-dJoECKdRbGCAT2Q7M1pBWL37w+4qRxo+ChfdMJBVIQc=";
     };
 
     patches = [
@@ -186,6 +188,7 @@ let
     '';
 
     dependencies = [
+      click
       click-default-group
       condense-json
       httpx2
@@ -198,6 +201,7 @@ let
       pyyaml
       setuptools # for pkg_resources
       sqlite-utils
+      typing-extensions
     ];
 
     nativeCheckInputs = [
