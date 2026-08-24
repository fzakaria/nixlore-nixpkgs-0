From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyvest: 6.0.0 -> 6.1.2
Date: Mon, 24 Aug 2026 14:50:04 +0000
Message-ID: <556099.patch.25b13a527ae0@nixpkgs.nixlore.dev>
In-Reply-To: <556099@nixpkgs.nixlore.dev>
References: <556099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556099/commits/25b13a527ae008c1625560db17af6cc8618c0269
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/PakitoSec/cyvest/releases/tag/v6.1.2
---
 pkgs/development/python-modules/cyvest/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyvest/default.nix b/pkgs/development/python-modules/cyvest/default.nix
index 4ec9fb1f298e..b95f1646a5e8 100644
--- a/pkgs/development/python-modules/cyvest/default.nix
+++ b/pkgs/development/python-modules/cyvest/default.nix
@@ -15,19 +15,19 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cyvest";
-  version = "6.0.0";
+  version = "6.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PakitoSec";
     repo = "cyvest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QJirMx/cr9QSCS3wSEDHSGjmBe9XWAtjBEh1ZiRWUGU=";
+    hash = "sha256-w2Cphhb1iNAFlJEglF1ndVRZErs6vc3+pb+BHYEp7Xw=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.8,<0.10.0" "uv_build"
+      --replace-fail "uv_build>=0.9.8,<0.12.0" "uv_build"
   '';
 
   pythonRelaxDeps = [ "pydantic" ];
