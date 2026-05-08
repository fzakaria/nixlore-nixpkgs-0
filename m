From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/39] alacarte: switch to python3Packages set from python3.pkgs
Date: Fri, 08 May 2026 15:49:45 +0000
Message-ID: <518115.patch.232d37516ae6@nixpkgs.nixlore.dev>
In-Reply-To: <518115@nixpkgs.nixlore.dev>
References: <518115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518115/commits/232d37516ae650bfb58f8f8439afda2124b21767
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alacarte/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alacarte/package.nix b/pkgs/by-name/al/alacarte/package.nix
index 4257eacdc176..da37902eb127 100644
--- a/pkgs/by-name/al/alacarte/package.nix
+++ b/pkgs/by-name/al/alacarte/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitLab,
   python3,
+  python3Packages,
   autoconf,
   automake,
   gettext,
@@ -15,7 +16,7 @@
   docbook_xsl,
   nix-update-script,
 }:
-python3.pkgs.buildPythonApplication (finalAttrs: {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "alacarte";
   version = "3.58.0";
 
@@ -46,7 +47,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     gtk3
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [ pygobject3 ];
+  propagatedBuildInputs = with python3Packages; [ pygobject3 ];
 
   configureScript = "./autogen.sh";
 
