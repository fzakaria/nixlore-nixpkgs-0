From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nginxModules: use nix-update-script with stable version policy
Date: Sat, 25 Jul 2026 19:19:05 +0000
Message-ID: <545717.patch.e2f0c106f8e4@nixpkgs.nixlore.dev>
In-Reply-To: <545717@nixpkgs.nixlore.dev>
References: <545717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545717/commits/e2f0c106f8e4ea646a94a337410c8a9c0269ae9f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/http/nginx/modules/builder.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/servers/http/nginx/modules/builder.nix b/pkgs/servers/http/nginx/modules/builder.nix
index a5cfcbf0d218..c6d25f1111a8 100644
--- a/pkgs/servers/http/nginx/modules/builder.nix
+++ b/pkgs/servers/http/nginx/modules/builder.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  nix-update-script,
 }:
 
 # This builder provides a thin facade that wraps the fod into a derivation
@@ -26,6 +27,13 @@ lib.extendMkDerivation {
       runHook postInstall
     '';
 
+    passthru = args.passthru or { } // {
+      updateScript =
+        args.passthru.updateScript or (nix-update-script {
+          extraArgs = [ "--version=stable" ];
+        });
+    };
+
     meta = (
       args.meta or { }
       // {
