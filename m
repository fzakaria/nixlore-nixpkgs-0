From: "Yann Hodiesne" <yann@hodiesne.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fex: pass --version-regex to nix-update-script
Date: Wed, 11 Nov 2026 16:21:20 +0000
Message-ID: <586798.patch.733766f2a3b2@nixpkgs.nixlore.dev>
In-Reply-To: <586798@nixpkgs.nixlore.dev>
References: <586798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586798/commits/733766f2a3b2abf4e3a9fcc3950c4732cf6c9284
X-GitHub-Login: yannhodiesne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fex/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 68380b71b12e..e075fdc3336f 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -266,7 +266,12 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^FEX-([0-9.]+)$"
+      ];
+    };
   };
 
   meta = {
