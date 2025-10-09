From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.arro3: 0.5.1 -> 0.6.5
Date: Thu, 09 Oct 2025 09:06:00 +0000
Message-ID: <450218.patch.3629b83ecfd0@nixpkgs.nixlore.dev>
In-Reply-To: <450218@nixpkgs.nixlore.dev>
References: <450218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450218/commits/3629b83ecfd0e7ff596f51d55801e2daacd01a34
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kylebarron/arro3/compare/py-v0.5.1...py-v0.6.5
---
 pkgs/development/python-modules/arro3/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/arro3/default.nix b/pkgs/development/python-modules/arro3/default.nix
index dcf3f038fdbb..c278dbc4d9c4 100644
--- a/pkgs/development/python-modules/arro3/default.nix
+++ b/pkgs/development/python-modules/arro3/default.nix
@@ -10,19 +10,19 @@
   pandas,
 }:
 let
-  version = "0.5.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "kylebarron";
     repo = "arro3";
     tag = "py-v${version}";
-    hash = "sha256-RTr+mf5slfxxvXp9cwPuy08AZUswPtIIRz+vngdg/k0=";
+    hash = "sha256-Zlc+M+h8pgYLLhEGgv2W6YfahYtdm9Q8ezVK+Kwd2lw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit version src;
     pname = "arro3-vendor";
-    hash = "sha256-YQA8Z86Ul8yAHncMgYrGmNe10KSpubHjaokCjaqTAxo=";
+    hash = "sha256-f36qIkQIu6Jl2hb3HJaMpnLbWVaR3z4WrQ1aLZr4VvQ=";
   };
 
   commonMeta = {
@@ -40,7 +40,7 @@ let
       pythonImportsCheck,
       dependencies ? [ ],
     }:
-    buildPythonPackage rec {
+    buildPythonPackage {
       inherit
         pname
         version
