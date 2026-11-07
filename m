From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] aws-lc: drop unnecessary postFixup
Date: Sat, 07 Nov 2026 14:11:16 +0000
Message-ID: <584503.patch.700af4a2db6e@nixpkgs.nixlore.dev>
In-Reply-To: <584503@nixpkgs.nixlore.dev>
References: <584503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584503/commits/700af4a2db6efee8cd87b84334c1847a4d46f0df
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after cmake files were moved into $dev, this stopped doing anything, as
it only checked $out. however, the generated cmake files already have
INTERFACE_INCLUDE_DIRECTORIES set to $dev/include, so it seems the
problem has been solved. see likely fix at:
https://github.com/aws/aws-lc/commit/1df4976a0bf947846b51a70b0af6aaed5ca3cd7e
---
 pkgs/by-name/aw/aws-lc/package.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index 1541d4f7d684..d806aeeceac9 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -125,20 +125,6 @@ stdenv.mkDerivation (finalAttrs: {
     moveToOutput share/rust "$dev"
   '';
 
-  # AWS-LC's generated *-targets.cmake files hardcode _IMPORT_PREFIX to $out
-  # and set INTERFACE_INCLUDE_DIRECTORIES to "$out/include", but headers live
-  # in $dev/include under multi-output splitting. Clear the broken claim so
-  # consumers fall back to stdenv's normal include-path propagation via
-  # buildInputs (which correctly resolves to $dev/include).
-  postFixup = ''
-    for f in $out/lib/{crypto,ssl}/cmake/*/*-targets.cmake; do
-      substituteInPlace "$f" \
-        --replace-fail \
-          'INTERFACE_INCLUDE_DIRECTORIES "\$<\$<BOOL:1>:>;''${_IMPORT_PREFIX}/include"' \
-          'INTERFACE_INCLUDE_DIRECTORIES ""'
-    done
-  '';
-
   __darwinAllowLocalNetworking = true;
 
   passthru = {
