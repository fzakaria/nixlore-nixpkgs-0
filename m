From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acltoolkit: update pname
Date: Sat, 24 Oct 2026 09:32:43 +0000
Message-ID: <578229.patch.26dfe8e40959@nixpkgs.nixlore.dev>
In-Reply-To: <578229@nixpkgs.nixlore.dev>
References: <578229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578229/commits/26dfe8e4095937f477b6a791f7918e7b45e58c3e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acltoolkit/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ac/acltoolkit/package.nix b/pkgs/by-name/ac/acltoolkit/package.nix
index 835995193872..4a5e50eca0eb 100644
--- a/pkgs/by-name/ac/acltoolkit/package.nix
+++ b/pkgs/by-name/ac/acltoolkit/package.nix
@@ -5,7 +5,7 @@
 }:
 
 python3Packages.buildPythonPackage (finalAttrs: {
-  pname = "acltoolkit";
+  pname = "acltoolkit-ad";
   version = "0.2.2-unstable-2023-02-03";
   pyproject = true;
 
@@ -17,10 +17,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
     hash = "sha256-97cbkGyIkq2Pk1hydMcViXWoh+Ipi3m0YvEYiaV4zcM=";
   };
 
-  postPatch = ''
-    # Ignore pinned versions
-    sed -i -e "s/==[0-9.]*//" setup.py
-  '';
+  pythonRelaxDeps = true;
 
   build-system = with python3Packages; [ setuptools ];
 
