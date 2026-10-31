From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsql-tools: use cacert bundle instead of vendored CA file
Date: Sat, 31 Oct 2026 02:22:36 +0000
Message-ID: <581232.patch.da7cb062506c@nixpkgs.nixlore.dev>
In-Reply-To: <581232@nixpkgs.nixlore.dev>
References: <581232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581232/commits/da7cb062506c0d3be856171ec4b038e3b73d7049
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
(cherry picked from commit a51bb30db66bd42970144e4967630e7605f5dca2)
---
 pkgs/by-name/pg/pgsql-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index 101eb38a575e..4120bd514758 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   autoPatchelfHook,
+  cacert,
   libxcrypt-legacy,
   makeBinaryWrapper,
   pgsql-tools,
@@ -70,6 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  preFixup = ''
+    rm $out/lib/pgsql-tools/_internal/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/lib/pgsql-tools/_internal/certifi/cacert.pem
+  '';
+
   doInstallCheck = true;
 
   passthru = {
