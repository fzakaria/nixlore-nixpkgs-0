From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ghostfolio: add ghostfolio-migrate helper
Date: Fri, 12 Jun 2026 03:10:17 +0000
Message-ID: <530912.patch.bcc95610fb83@nixpkgs.nixlore.dev>
In-Reply-To: <530912@nixpkgs.nixlore.dev>
References: <530912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530912/commits/bcc95610fb83efc76958c39ed75b911fd69a7683
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f060bfb291f422728ae46b6f750c846269e7bba)
---
 pkgs/by-name/gh/ghostfolio/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gh/ghostfolio/package.nix b/pkgs/by-name/gh/ghostfolio/package.nix
index c3a715cc1b90..9a4aa2f0f529 100644
--- a/pkgs/by-name/gh/ghostfolio/package.nix
+++ b/pkgs/by-name/gh/ghostfolio/package.nix
@@ -7,6 +7,7 @@
   openssl,
   prisma_7,
   prisma-engines_7,
+  runtimeShell,
 }:
 
 buildNpmPackage (finalAttrs: {
@@ -86,6 +87,14 @@ buildNpmPackage (finalAttrs: {
         }
       )}
 
+    cat > $out/bin/ghostfolio-migrate <<EOF
+    #!${runtimeShell}
+    set -euo pipefail
+    ${lib.getExe prisma_7} migrate deploy --config "$out/lib/ghostfolio/api/prisma.config.ts"
+    ${lib.getExe prisma_7} db seed --config "$out/lib/ghostfolio/api/prisma.config.ts"
+    EOF
+    chmod +x $out/bin/ghostfolio-migrate
+
     # For compatibility
     mkdir -p $out/lib/node_modules
     ln -sr $out/lib/ghostfolio $out/lib/node_modules/ghostfolio
