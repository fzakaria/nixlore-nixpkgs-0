From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] memos: set version in go code
Date: Sat, 27 Jun 2026 10:24:31 +0000
Message-ID: <535978.patch.f7b833a5ccc8@nixpkgs.nixlore.dev>
In-Reply-To: <535978@nixpkgs.nixlore.dev>
References: <535978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535978/commits/f7b833a5ccc89af37bbc6cf9425748b98d2126b4
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes apps like Moe Memos which rely on the server properly
advertising its version (via the /api/v1/instance/profile endpoint)

(cherry picked from commit 82ba60cac5a8cc84d3d45a5ef3df243fd6b58da0)
---
 pkgs/by-name/me/memos/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/me/memos/package.nix b/pkgs/by-name/me/memos/package.nix
index c049708ddf03..f772102b70a4 100644
--- a/pkgs/by-name/me/memos/package.nix
+++ b/pkgs/by-name/me/memos/package.nix
@@ -52,6 +52,10 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-BoJxFpfKS/LByvK4AlTNc4gA/aNIvgLzoFOgyal+aF8=";
 
+  ldflags = [
+    "-X github.com/usememos/memos/internal/version.Version=${finalAttrs.version}"
+  ];
+
   preBuild = ''
     rm -rf server/router/frontend/dist
     cp -r ${finalAttrs.memos-web} server/router/frontend/dist
