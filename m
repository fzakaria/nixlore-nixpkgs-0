From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: 2.1.1 -> 2.2.0
Date: Sat, 17 Oct 2026 18:20:20 +0000
Message-ID: <575350.patch.b31ba7f718c3@nixpkgs.nixlore.dev>
In-Reply-To: <575350@nixpkgs.nixlore.dev>
References: <575350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575350/commits/b31ba7f718c39643d1e57a0133bcad1c7270fe7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Fraunhofer-AISEC/gallia/releases/tag/v2.2.0
---
 pkgs/by-name/ga/gallia/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ga/gallia/package.nix b/pkgs/by-name/ga/gallia/package.nix
index f1b0264ed767..c204d17a6ec3 100644
--- a/pkgs/by-name/ga/gallia/package.nix
+++ b/pkgs/by-name/ga/gallia/package.nix
@@ -8,23 +8,16 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gallia";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Fraunhofer-AISEC";
     repo = "gallia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vM19d5alD9xhFgR4are0pDhJyNiUY320nJmjEF2BvxM=";
+    hash = "sha256-0qEMYZ3DgZYfdvXAPhrNi47QoyObc/mAd7DxYxg2BwI=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.11,<0.10.0" "uv_build"
-  '';
-
-  pythonRelaxDeps = [ "pydantic" ];
-
   build-system = with python3.pkgs; [ uv-build ];
 
   dependencies = with python3.pkgs; [
