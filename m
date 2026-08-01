From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] menumaker: 0.99.13 -> 0.99.14 `versionCheckHook` added
Date: Sat, 01 Aug 2026 12:23:27 +0000
Message-ID: <548070.patch.ca17ba08bc6a@nixpkgs.nixlore.dev>
In-Reply-To: <548070@nixpkgs.nixlore.dev>
References: <548070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548070/commits/ca17ba08bc6a47a32306279845c6a76815c4290a
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/menumaker/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/menumaker/package.nix b/pkgs/by-name/me/menumaker/package.nix
index 897954e12d3a..c150410c8e3b 100644
--- a/pkgs/by-name/me/menumaker/package.nix
+++ b/pkgs/by-name/me/menumaker/package.nix
@@ -2,19 +2,23 @@
   lib,
   fetchurl,
   python3Packages,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "menumaker";
-  version = "0.99.13";
+  version = "0.99.14";
 
   src = fetchurl {
     url = "mirror://sourceforge/menumaker/menumaker-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-JBXs5hnt1snbnB1hi7q7HBI7rNp0OoalLeIM0uJCdkE=";
+    sha256 = "sha256-EeldDnajuFD1ffgbxVYCIr1gFBxXUbbpvQXDzVVg1lo=";
   };
 
   pyproject = false;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   meta = {
     description = "Heuristics-driven menu generator for several window managers";
     mainProgram = "mmaker";
