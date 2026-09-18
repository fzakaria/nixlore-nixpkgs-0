From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/52] inspector: remove explicit strictDeps, modernize
Date: Fri, 18 Sep 2026 16:32:27 +0000
Message-ID: <564645.patch.97fb423016a0@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/97fb423016a034ce80d992a63c6921abef756284
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inspector/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/in/inspector/package.nix b/pkgs/by-name/in/inspector/package.nix
index ac6cf72728fd..5b82436086ce 100644
--- a/pkgs/by-name/in/inspector/package.nix
+++ b/pkgs/by-name/in/inspector/package.nix
@@ -17,7 +17,7 @@
   pciutils,
 }:
 
-python3Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "inspector";
   version = "0.2.0";
   pyproject = false;
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication rec {
   src = fetchFromGitHub {
     owner = "Nokse22";
     repo = "inspector";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-tjQCF2Tyv7/NWgrwHu+JPpnLECfDmQS77EVLBt+cRTs=";
   };
 
@@ -51,8 +51,6 @@ python3Packages.buildPythonApplication rec {
     pciutils
   ];
 
-  strictDeps = true;
-
   meta = {
     homepage = "https://github.com/Nokse22/inspector";
     description = "Gtk4 Libadwaita wrapper for various system info cli commands";
@@ -64,4 +62,4 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "inspector";
     maintainers = with lib.maintainers; [ mksafavi ];
   };
-}
+})
