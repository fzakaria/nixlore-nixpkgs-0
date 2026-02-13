From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/36] rPackages.b32: fix build
Date: Fri, 13 Feb 2026 06:13:19 +0000
Message-ID: <490019.patch.66680e2869c9@nixpkgs.nixlore.dev>
In-Reply-To: <490019@nixpkgs.nixlore.dev>
References: <490019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490019/commits/66680e2869c909d2132d3a3599f33bb8f59c3f1f
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c7ae224ef390..361cef68487c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -431,6 +431,10 @@ let
       cargo
       rustc
     ];
+    b32 = with pkgs; [
+      cargo
+      rustc
+    ];
     audio = [ pkgs.portaudio ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
@@ -3143,6 +3147,10 @@ let
       '';
     });
 
+    b32 = old.b32.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
+    });
+
     pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
       postPatch = ''
         patchShebangs configure
