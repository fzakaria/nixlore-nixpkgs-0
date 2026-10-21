From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lessc: prune deps before installing
Date: Wed, 21 Oct 2026 04:20:46 +0000
Message-ID: <576676.patch.c6d7799f1829@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676/commits/c6d7799f1829b61e7ab08e13a0741c33d2cb2aa8
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~250mb of install size
---
 pkgs/by-name/le/lessc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/le/lessc/package.nix b/pkgs/by-name/le/lessc/package.nix
index cd2909a92b20..f21eca2af183 100644
--- a/pkgs/by-name/le/lessc/package.nix
+++ b/pkgs/by-name/le/lessc/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    CI=true pnpm prune --prod --ignore-scripts
     mkdir -p $out/{bin,lib/lessc}
     cp -r {packages,node_modules} $out/lib/lessc
     chmod +x $out/lib/lessc/packages/less/bin/lessc
