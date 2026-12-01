From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] smpmgr: 0.18.1 -> 0.20.2
Date: Tue, 01 Dec 2026 17:20:01 +0000
Message-ID: <596191.patch.5491fee10928@nixpkgs.nixlore.dev>
In-Reply-To: <596191@nixpkgs.nixlore.dev>
References: <596191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596191/commits/5491fee10928367409535fa99a2be46b06a568f4
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 0.19.1 accepts typer up to 0.27, and version 0.20.0 requires
smpclient 7.4.0. Nixpkgs now has both versions, thus remove
pythonRelaxDeps.

Add rich to the dependencies, because upstream declares it as a
direct dependency.

Version 0.20.0 adds the "image slot-info" command.

Changelog: https://github.com/intercreate/smpmgr/compare/0.18.1...0.20.2
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sm/smpmgr/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sm/smpmgr/package.nix b/pkgs/by-name/sm/smpmgr/package.nix
index 5d1506b9789d..083d7bd308f1 100644
--- a/pkgs/by-name/sm/smpmgr/package.nix
+++ b/pkgs/by-name/sm/smpmgr/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smpmgr";
-  version = "0.18.1";
+  version = "0.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "intercreate";
     repo = "smpmgr";
     tag = finalAttrs.version;
-    hash = "sha256-Kcd6D995bS9GbytkTPam0KKuqNjuajMjDMfKx7TWm20=";
+    hash = "sha256-ZGhPEcACtYW12QTiUGeJfO/zmw6Slkb0z0iHgS04R4c=";
   };
 
   build-system = with python3Packages; [
@@ -22,16 +22,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
     poetry-dynamic-versioning
   ];
 
-  pythonRelaxDeps = [
-    "typer"
-    "smpclient"
-  ];
-
   dependencies =
     with python3Packages;
     [
       click
       readchar
+      rich
       smpclient
       typer
     ]
