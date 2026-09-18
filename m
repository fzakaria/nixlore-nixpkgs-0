From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/52] apio: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:08 +0000
Message-ID: <564645.patch.ed94d51c3ce9@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/ed94d51c3ce9b828700c680d66f2ea97ff0754c8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apio/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
index f700bb53578c..0d9fb3e65210 100644
--- a/pkgs/by-name/ap/apio/package.nix
+++ b/pkgs/by-name/ap/apio/package.nix
@@ -6,7 +6,7 @@
   scons,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "apio";
   version = "0.9.5";
 
@@ -15,7 +15,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "FPGAwars";
     repo = "apio";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VU4tOszGkw20DWW2SerFsnjFiSkrSwqBcwosGnHJfU8=";
   };
 
@@ -75,8 +75,6 @@ python3Packages.buildPythonApplication rec {
 
   pytestFlags = [ "--offline" ];
 
-  strictDeps = true;
-
   meta = {
     description = "Open source ecosystem for open FPGA boards";
     mainProgram = "apio";
@@ -84,4 +82,4 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ Luflosi ];
   };
-}
+})
