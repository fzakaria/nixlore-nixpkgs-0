From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/39] adcskiller: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:40 +0000
Message-ID: <518115.patch.6e96dd9a25ee@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/6e96dd9a25ee7f7e8d25429bfc28f30b32f0b416
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adcskiller/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adcskiller/package.nix b/pkgs/by-name/ad/adcskiller/package.nix
index f7fc354e5cb5..e02aaf0e9824 100644
--- a/pkgs/by-name/ad/adcskiller/package.nix
+++ b/pkgs/by-name/ad/adcskiller/package.nix
@@ -1,11 +1,11 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
   coercer,
 }:
 
-python3.pkgs.buildPythonApplication {
+python3Packages.buildPythonApplication {
   pname = "adcskiller";
   version = "0-unstable-2024-05-19";
   pyproject = false;
@@ -21,7 +21,7 @@ python3.pkgs.buildPythonApplication {
     coercer
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
+  propagatedBuildInputs = with python3Packages; [
     ldap3
     certipy
   ];
