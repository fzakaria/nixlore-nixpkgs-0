From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdxgen: Prune deps before installation
Date: Wed, 21 Oct 2026 03:54:47 +0000
Message-ID: <576671.patch.140af6d7eef9@nixpkgs.nixlore.dev>
In-Reply-To: <576671@nixpkgs.nixlore.dev>
References: <576671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576671/commits/140af6d7eef962d6d20f583d0148415e87a2c457
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves 150MB of derivation size
---
 pkgs/by-name/cd/cdxgen/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 6acc880e371f..68177256b6fe 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    # Remove development dependencies to shrink closure size
+    CI=true pnpm prune --prod --ignore-scripts
     mkdir -p $out/bin $out/lib
     cp -r * $out/lib
 
