From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] aonsoku: reduce closure size
Date: Tue, 03 Nov 2026 10:57:30 +0000
Message-ID: <582637.patch.086f64406512@nixpkgs.nixlore.dev>
In-Reply-To: <582637@nixpkgs.nixlore.dev>
References: <582637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582637/commits/086f6440651255ffa87d82cdec8ca197455d69e4
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ao/aonsoku/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ao/aonsoku/package.nix b/pkgs/by-name/ao/aonsoku/package.nix
index 030d19faa23c..456388cd7c2f 100644
--- a/pkgs/by-name/ao/aonsoku/package.nix
+++ b/pkgs/by-name/ao/aonsoku/package.nix
@@ -71,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
     pnpm run electron:build
+    CI=true pnpm prune --prod --ignore-scripts
     runHook postBuild
   '';
 
