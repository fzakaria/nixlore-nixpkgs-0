From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nginxModules: test nginx build in passthru
Date: Sat, 25 Jul 2026 19:19:07 +0000
Message-ID: <545717.patch.30538743b250@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/30538743b2500a865bfedd5e327754261803569f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/builder.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/builder.nix b/pkgs/servers/http/nginx/modules/builder.nix
index c6d25f1111a8..9289199c96f1 100644
--- a/pkgs/servers/http/nginx/modules/builder.nix
+++ b/pkgs/servers/http/nginx/modules/builder.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   nix-update-script,
+  nginx,
 }:
 
 # This builder provides a thin facade that wraps the fod into a derivation
@@ -32,6 +33,12 @@ lib.extendMkDerivation {
         args.passthru.updateScript or (nix-update-script {
           extraArgs = [ "--version=stable" ];
         });
+      tests = {
+        nginx = nginx.override {
+          modules = [ finalAttrs.finalPackage ];
+        };
+      }
+      // args.passthru.tests or { };
     };
 
     meta = (
