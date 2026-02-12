From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balatro: fix missing quote
Date: Thu, 12 Feb 2026 14:31:10 +0000
Message-ID: <489805.patch.10910c4c0336@nixpkgs.nixlore.dev>
In-Reply-To: <489805@nixpkgs.nixlore.dev>
References: <489805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489805/commits/10910c4c03365ae3b813615f415dcb8c737fbecb
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another rebase issue.
---
 pkgs/by-name/ba/balatro/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/balatro/package.nix b/pkgs/by-name/ba/balatro/package.nix
index 5e06b59caec2..0b7e85ad56e7 100644
--- a/pkgs/by-name/ba/balatro/package.nix
+++ b/pkgs/by-name/ba/balatro/package.nix
@@ -153,7 +153,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeWrapper $out/share/Balatro $out/bin/balatro ${lib.optionalString withMods ''
       --prefix LD_PRELOAD : '${lovely-injector}/lib/liblovely.so' \
-      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}''}
+      --prefix LD_LIBRARY_PATH : '${lib.makeLibraryPath [ curl ]}'
+    ''}
 
     runHook postInstall
   '';
