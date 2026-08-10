From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/36] tclPackages.tcl-opencl: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:28 +0000
Message-ID: <551143.patch.d474c2cd3bd7@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/d474c2cd3bd7c33899f2d04178a35186713bf196
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tcl-modules/by-name/tc/tcl-opencl/package.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix
index 8113529518f7..89a46457642b 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcl-opencl/package.nix
@@ -7,14 +7,14 @@
   vectcl,
 }:
 
-mkTclDerivation rec {
+mkTclDerivation (finalAttrs: {
   pname = "tcl-opencl";
   version = "0.8";
 
   src = fetchFromGitHub {
     owner = "ray2501";
     repo = "tcl-opencl";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-nVqHWP6YbWbOAJsz0+4xYkOW3zWVmwhOI421Ak+8E3Q=";
   };
 
@@ -37,4 +37,4 @@ mkTclDerivation rec {
     maintainers = with lib.maintainers; [ fgaz ];
     license = lib.licenses.mit;
   };
-}
+})
