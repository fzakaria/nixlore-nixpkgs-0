From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgsql-tools: use cacert bundle instead of vendored CA file
Date: Sun, 25 Oct 2026 01:06:50 +0000
Message-ID: <578585.patch.a51bb30db66b@nixpkgs.nixlore.dev>
In-Reply-To: <578585@nixpkgs.nixlore.dev>
References: <578585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578585/commits/a51bb30db66bd42970144e4967630e7605f5dca2
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/pg/pgsql-tools/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pg/pgsql-tools/package.nix b/pkgs/by-name/pg/pgsql-tools/package.nix
index b6fc51cbe2a7..bc4fa4df0d45 100644
--- a/pkgs/by-name/pg/pgsql-tools/package.nix
+++ b/pkgs/by-name/pg/pgsql-tools/package.nix
@@ -3,6 +3,7 @@
   lib,
   fetchurl,
   autoPatchelfHook,
+  cacert,
   libxcrypt-legacy,
   makeBinaryWrapper,
   openssl,
@@ -92,6 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     popd
   '';
 
+  preFixup = ''
+    rm $out/lib/pgsql-tools/_internal/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/lib/pgsql-tools/_internal/certifi/cacert.pem
+  '';
+
   dontAutoPatchelf = true;
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
