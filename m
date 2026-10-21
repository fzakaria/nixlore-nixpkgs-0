From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commitlint: Clean up node deps before install
Date: Wed, 21 Oct 2026 03:02:37 +0000
Message-ID: <576656.patch.0201fe5658ca@nixpkgs.nixlore.dev>
In-Reply-To: <576656@nixpkgs.nixlore.dev>
References: <576656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576656/commits/0201fe5658ca9fdcc3b93cb3ee564fa92a46ff12
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves nearly 470MB of space in the derivation.
---
 pkgs/by-name/co/commitlint/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
index 2b5481a76839..736ba21a7fed 100644
--- a/pkgs/by-name/co/commitlint/package.nix
+++ b/pkgs/by-name/co/commitlint/package.nix
@@ -73,6 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    rm -rf node_modules
     yarn install --offline --production --ignore-scripts
     mkdir -p $out/bin
     mkdir -p $out/lib/node_modules/@commitlint/root
