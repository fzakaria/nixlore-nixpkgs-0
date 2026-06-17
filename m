From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ramalama: 0.19.0 -> 0.22.0
Date: Wed, 17 Jun 2026 13:17:35 +0000
Message-ID: <532665.patch.4cc6296c7970@nixpkgs.nixlore.dev>
In-Reply-To: <532665@nixpkgs.nixlore.dev>
References: <532665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532665/commits/4cc6296c79709eb37c56bf27f8a41606fd7ed5cc
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/containers/ramalama/releases/tag/v0.22.0
---
 pkgs/by-name/ra/ramalama/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index d3ca8cfaded3..57743980dedf 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -15,14 +15,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "ramalama";
-  version = "0.19.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "ramalama";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9y7H1Iq/Dn89NIJDegY8lbII4ehx3jhulyOEkBIm4Nk=";
+    hash = "sha256-k3VfZ9+ATu2Cwx531D0WVagjn1ZMIKR1i3yyq+3IGJ4=";
   };
 
   build-system = with python3Packages; [
@@ -34,7 +34,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     argcomplete
     bcrypt
     pyyaml
-    jsonschema
     jinja2
   ];
 
@@ -44,6 +43,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   postPatch = ''
     substituteInPlace ramalama/config.py --replace-fail "{sys.prefix}" "$out"
+    patchShebangs hack/markdown-preprocess
   '';
 
   preBuild = ''
