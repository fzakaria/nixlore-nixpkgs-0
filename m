From: "Bruno BELANYI" <bruno@belanyi.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nginx-sso: fix 'tests' eval
Date: Fri, 30 Oct 2026 15:02:41 +0000
Message-ID: <581007.patch.3e470d49cfef@nixpkgs.nixlore.dev>
In-Reply-To: <581007@nixpkgs.nixlore.dev>
References: <581007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581007/commits/3e470d49cfefbb4c3d16327dd37581c48ebca34a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/nginx-sso/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ng/nginx-sso/package.nix b/pkgs/by-name/ng/nginx-sso/package.nix
index 68d3f9680d09..9bf2da06d3d4 100644
--- a/pkgs/by-name/ng/nginx-sso/package.nix
+++ b/pkgs/by-name/ng/nginx-sso/package.nix
@@ -24,7 +24,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru.tests = {
-    inherit (nixosTests) nginx-sso;
+    nginx-sso = nixosTests.nginx.mainline.sso;
   };
 
   meta = {
