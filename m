From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conpass: 0.1.2 -> 0.3.0
Date: Sat, 14 Nov 2026 12:27:25 +0000
Message-ID: <588126.patch.23c4e9067f4c@nixpkgs.nixlore.dev>
In-Reply-To: <588126@nixpkgs.nixlore.dev>
References: <588126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588126/commits/23c4e9067f4c9672e0836a264855a12874680420
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/login-securite/conpass/releases/tag/v0.3.0
---
 pkgs/by-name/co/conpass/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/conpass/package.nix b/pkgs/by-name/co/conpass/package.nix
index 816b99817afc..29fc21563077 100644
--- a/pkgs/by-name/co/conpass/package.nix
+++ b/pkgs/by-name/co/conpass/package.nix
@@ -6,24 +6,23 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "conpass";
-  version = "0.1.2";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "login-securite";
     repo = "conpass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7o4aQ6qpaWimWqgFO35Wht7mQsdVezoPTm7hp54FWR8=";
+    hash = "sha256-EXmmLL2z/jG3ThIyOXnJbYoorOg40HRhJ/74hN44NO4=";
   };
 
-  build-system = with python3.pkgs; [
-    setuptools
-  ];
+  build-system = with python3.pkgs; [ hatchling ];
 
   dependencies = with python3.pkgs; [
     impacket
     python-ldap
     rich
+    typer
   ];
 
   # Project has no tests
