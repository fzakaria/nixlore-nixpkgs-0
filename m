From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-burnin: 0.4.0 -> 0.4.4
Date: Sat, 03 Oct 2026 19:45:09 +0000
Message-ID: <569942.patch.3d21a0f3e5ef@nixpkgs.nixlore.dev>
In-Reply-To: <569942@nixpkgs.nixlore.dev>
References: <569942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569942/commits/3d21a0f3e5ef94fcfc4e633029b56cea944be6f9
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-burnin/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tt/tt-burnin/package.nix b/pkgs/by-name/tt/tt-burnin/package.nix
index 001b4cca5bf9..087872cea41e 100644
--- a/pkgs/by-name/tt/tt-burnin/package.nix
+++ b/pkgs/by-name/tt/tt-burnin/package.nix
@@ -1,27 +1,30 @@
 {
   lib,
   fetchFromGitHub,
-  python3Packages,
+  python313Packages,
   versionCheckHook,
 }:
-python3Packages.buildPythonApplication (finalAttrs: {
+# jsons depends on typish, which is disabled on Python 3.14
+# TODO: switch back to python3Packages once typish supports Python 3.14
+python313Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-burnin";
-  version = "0.4.0";
+  version = "0.4.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-burnin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NI32BerBCuMMulB2fsseeoWI50iklpNqMyTs4BArl2A=";
+    hash = "sha256-ZHc9qhOZE8fv/oj0bHGTyncZNT1mJtk1pFAPCRY4TtE=";
   };
 
-  build-system = with python3Packages; [
+  build-system = with python313Packages; [
     setuptools
     setuptools-scm
   ];
 
-  dependencies = with python3Packages; [
+  dependencies = with python313Packages; [
     pyluwen
     tt-tools-common
     jsons
