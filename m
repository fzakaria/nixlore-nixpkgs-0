From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: prune dependencies
Date: Mon, 02 Nov 2026 22:50:29 +0000
Message-ID: <582444.patch.fe277b3e0010@nixpkgs.nixlore.dev>
In-Reply-To: <582444@nixpkgs.nixlore.dev>
References: <582444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582444/commits/fe277b3e0010e28ecf33aa71035eb10aacded611
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karakeep/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 11c7d1d23d66..aab1ddd10603 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -88,6 +88,8 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm run build
     popd
 
+    pnpm prune --prod
+
     runHook postBuild
   '';
 
