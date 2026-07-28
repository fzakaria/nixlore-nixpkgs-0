From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irrd: 4.5.2 -> 4.5.3
Date: Tue, 28 Jul 2026 07:55:33 +0000
Message-ID: <546581.patch.ff39e340e6d3@nixpkgs.nixlore.dev>
In-Reply-To: <546581@nixpkgs.nixlore.dev>
References: <546581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546581/commits/ff39e340e6d3bd14a4d9da14a222d49bed18199b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://irrd.readthedocs.io/en/stable/releases/4.5.3/
Diff: https://github.com/irrdnet/irrd/compare/v4.5.2...v4.5.3
(cherry picked from commit 1df0a985d78bfa4f5443827538e10dc49f41c84b)
---
 pkgs/by-name/ir/irrd/package.nix | 20 ++------------------
 1 file changed, 2 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ir/irrd/package.nix b/pkgs/by-name/ir/irrd/package.nix
index 55b5674e1f18..a45c06f5c234 100644
--- a/pkgs/by-name/ir/irrd/package.nix
+++ b/pkgs/by-name/ir/irrd/package.nix
@@ -47,36 +47,20 @@ let
         doCheck = false;
       });
 
-      # ariadne 0.29+ is missing 'convert_kwargs_to_snake_case'
-      ariadne = prev.ariadne.overridePythonAttrs (oldAttrs: rec {
-        version = "0.28.0";
-        src =
-          fetchPypi {
-            inherit (oldAttrs) pname;
-            inherit version;
-            hash = "sha256-gW66L7djPo4nHjd/UN18IPYFo956wzSqM+p1AZF/qnw=";
-          }
-          // {
-            tag = version;
-          };
-        patches = [ ];
-        doCheck = false;
-      });
-
     };
   };
 in
 
 py.pkgs.buildPythonPackage (finalAttrs: {
   pname = "irrd";
-  version = "4.5.2";
+  version = "4.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "irrdnet";
     repo = "irrd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Lr2+3pG22l479mNrn1JFiea+zp+n9qWVX1yTp0Cj4Ds=";
+    hash = "sha256-XXqG/ygW5EbhKs4T5r9w/6URlv7y37+sjhWagI4n2pg=";
   };
 
   pythonRelaxDeps = true;
