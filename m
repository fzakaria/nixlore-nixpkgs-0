From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/48] python3Packages.zipp: enable structuredAttrs, use finalAttrs
Date: Mon, 27 Jul 2026 10:42:39 +0000
Message-ID: <546248.patch.0e6074aa643e@nixpkgs.nixlore.dev>
In-Reply-To: <546248@nixpkgs.nixlore.dev>
References: <546248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546248/commits/0e6074aa643e52fc332e51ab7611c05281ad8d2e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/zipp/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zipp/default.nix b/pkgs/development/python-modules/zipp/default.nix
index b6f3f2cfcc10..1b9e5d57caa0 100644
--- a/pkgs/development/python-modules/zipp/default.nix
+++ b/pkgs/development/python-modules/zipp/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  zipp = buildPythonPackage rec {
+  zipp = buildPythonPackage (finalAttrs: {
     pname = "zipp";
     version = "4.1.0";
     pyproject = true;
@@ -17,7 +17,7 @@ let
     src = fetchFromGitHub {
       owner = "jaraco";
       repo = "zipp";
-      tag = "v${version}";
+      tag = "v${finalAttrs.version}";
       hash = "sha256-qFsCud+fKDULbIF3LLGh6su/Sm1YjcvKe0+R9GH/Ies=";
     };
 
@@ -47,12 +47,14 @@ let
       });
     };
 
+    __structuredAttrs = true;
+
     meta = {
       description = "Pathlib-compatible object wrapper for zip files";
       homepage = "https://github.com/jaraco/zipp";
       license = lib.licenses.mit;
       maintainers = [ ];
     };
-  };
+  });
 in
 zipp
