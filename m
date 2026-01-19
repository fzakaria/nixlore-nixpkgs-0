From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] smoked-salmon: use finalAttrs
Date: Mon, 19 Jan 2026 11:57:05 +0000
Message-ID: <481613.patch.c726674ac081@nixpkgs.nixlore.dev>
In-Reply-To: <481613@nixpkgs.nixlore.dev>
References: <481613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481613/commits/c726674ac081caa1a35dd76e7818a0726f148182
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index 9c38d4fbd84c..56a8174bba68 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -17,7 +17,7 @@ let
     sox
   ];
 in
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smoked-salmon";
   version = "0.9.7.4";
   pyproject = true;
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "smokin-salmon";
     repo = "smoked-salmon";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-JOwqu/Hu7BjYLo3DdL6o+9TI/OQvlgj5Xu8WQ0cujwo=";
   };
 
@@ -74,7 +74,7 @@ python3Packages.buildPythonApplication rec {
     "--suffix"
     "PATH"
     ":"
-    (lib.makeBinPath runtimeDeps)
+    (lib.makeBinPath finalAttrs.passthru.runtimeDeps)
   ];
 
   passthru = {
@@ -91,4 +91,4 @@ python3Packages.buildPythonApplication rec {
       undefined-landmark
     ];
   };
-}
+})
