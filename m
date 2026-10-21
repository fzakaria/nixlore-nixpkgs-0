From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mystmd: Prune non-prod deps before install
Date: Wed, 21 Oct 2026 03:16:22 +0000
Message-ID: <576660.patch.84b91dd709be@nixpkgs.nixlore.dev>
In-Reply-To: <576660@nixpkgs.nixlore.dev>
References: <576660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576660/commits/84b91dd709be930d69d12718363b99fdfef2f86d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves 450MB of install size
---
 pkgs/by-name/my/mystmd/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
index 403f118c7c89..eadcdc072006 100644
--- a/pkgs/by-name/my/mystmd/package.nix
+++ b/pkgs/by-name/my/mystmd/package.nix
@@ -90,6 +90,8 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    chmod -R +w ./node_modules
+    bun prune --production
     mkdir -p $out/lib
     cp -r node_modules $out/lib/
     cp -r packages $out/lib/
