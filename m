From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/39] adenum: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:41 +0000
Message-ID: <518115.patch.68bc9a2d136a@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/68bc9a2d136a6506660e2efa2a7171b7e6dd4f46
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adenum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adenum/package.nix b/pkgs/by-name/ad/adenum/package.nix
index c44a4e2d37bf..91a4bc149b30 100644
--- a/pkgs/by-name/ad/adenum/package.nix
+++ b/pkgs/by-name/ad/adenum/package.nix
@@ -2,10 +2,10 @@
   lib,
   fetchFromGitHub,
   john,
-  python3,
+  python3Packages,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "adenum";
   version = "0-unstable-2022-04-01";
   pyproject = false;
@@ -18,7 +18,7 @@ python3.pkgs.buildPythonApplication {
   };
 
   propagatedBuildInputs =
-    with python3.pkgs;
+    with python3Packages;
     [
       impacket
       pwntools
