From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crackql: standardize version number, add updateScript
Date: Sat, 20 Sep 2025 20:49:58 +0000
Message-ID: <444769.patch.eb9071b6f230@nixpkgs.nixlore.dev>
In-Reply-To: <444769@nixpkgs.nixlore.dev>
References: <444769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444769/commits/eb9071b6f230ae3c21347aca787d913aca6f9df0
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crackql/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crackql/package.nix b/pkgs/by-name/cr/crackql/package.nix
index 7bbc573c3b77..c2f3eecfb47e 100644
--- a/pkgs/by-name/cr/crackql/package.nix
+++ b/pkgs/by-name/cr/crackql/package.nix
@@ -1,19 +1,20 @@
 {
   lib,
   fetchFromGitHub,
+  nix-update-script,
   python3,
 }:
 
 python3.pkgs.buildPythonApplication {
   pname = "crackql";
-  version = "unstable-20230818";
+  version = "1.0-unstable-2023-08-18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nicholasaleks";
     repo = "CrackQL";
-    # rev = "refs/tags/${version}";
-    # Switch to tag with the next update
+    # tag = version;
+    # Switch to tag (and remove the extraArgs from the updateScript) next update
     rev = "ac26a44c2dd201f65da0d1c3f95eaf776ed1b2dd";
     hash = "sha256-XlHbGkwdOV1nobjtQP/M3IIEuzXHBuwf52EsXf3MWoM=";
   };
@@ -33,6 +34,10 @@ python3.pkgs.buildPythonApplication {
     typing-extensions
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = with lib; {
     description = "GraphQL password brute-force and fuzzing utility";
     mainProgram = "crackql";
