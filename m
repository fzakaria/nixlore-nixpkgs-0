From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netexec: 1.5.0 -> 1.5.1
Date: Fri, 27 Feb 2026 16:27:32 +0000
Message-ID: <494866.patch.6e8f7f95920c@nixpkgs.nixlore.dev>
In-Reply-To: <494866@nixpkgs.nixlore.dev>
References: <494866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494866/commits/6e8f7f95920c103c1562d2b89152d0d468eee98c
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Pennyw0rth/NetExec/releases/tag/v1.5.1

Fixes https://github.com/NixOS/nixpkgs/issues/494755 / CVE-2026-27884
---
 pkgs/by-name/ne/netexec/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ne/netexec/package.nix b/pkgs/by-name/ne/netexec/package.nix
index 9f28b6f9da0d..b3974dc5fe7b 100644
--- a/pkgs/by-name/ne/netexec/package.nix
+++ b/pkgs/by-name/ne/netexec/package.nix
@@ -28,14 +28,14 @@ let
 in
 python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "netexec";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Pennyw0rth";
     repo = "NetExec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gGyaEifIveoeVdeviLiQ6ZIHku//h9Hp84ffktAgxDY=";
+    hash = "sha256-BKqBmpA2cSKwC9zX++Z6yTSDIyr4iZVGC/Eea6zoMLQ=";
   };
 
   pythonRelaxDeps = true;
@@ -103,9 +103,6 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   nativeCheckInputs = with python.pkgs; [ pytestCheckHook ] ++ [ writableTmpDirAsHomeHook ];
 
-  # Tests no longer works out-of-box with 1.3.0
-  doCheck = false;
-
   meta = {
     description = "Network service exploitation tool (maintained fork of CrackMapExec)";
     homepage = "https://github.com/Pennyw0rth/NetExec";
