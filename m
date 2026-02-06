From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 68/68] xenon: refactor
Date: Fri, 06 Feb 2026 21:30:40 +0000
Message-ID: <487760.patch.1eda8362dab2@nixpkgs.nixlore.dev>
In-Reply-To: <487760@nixpkgs.nixlore.dev>
References: <487760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487760/commits/1eda8362dab2f567afa72bd62514fb84d98af982
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xe/xenon/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/xe/xenon/package.nix b/pkgs/by-name/xe/xenon/package.nix
index 4436e2cb4fcd..2aa902a11f11 100644
--- a/pkgs/by-name/xe/xenon/package.nix
+++ b/pkgs/by-name/xe/xenon/package.nix
@@ -4,17 +4,13 @@
   python3,
 }:
 
-let
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "xenon";
   version = "0.9.3";
-in
-python3.pkgs.buildPythonApplication {
-
-  inherit pname version;
   pyproject = true;
 
   src = fetchPypi {
-    inherit pname version;
+    inherit (finalAttrs) pname version;
     hash = "sha256-SnU42LoIql15BV+z4LI5PAvW19FqSrD83vAu8fEKQ/o=";
   };
 
@@ -37,4 +33,4 @@ python3.pkgs.buildPythonApplication {
     maintainers = with lib.maintainers; [ jfvillablanca ];
     mainProgram = "xenon";
   };
-}
+})
