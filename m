From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] static-server: add updateScript
Date: Tue, 20 Oct 2026 12:18:28 +0000
Message-ID: <576378.patch.e34ea71af295@nixpkgs.nixlore.dev>
In-Reply-To: <576378@nixpkgs.nixlore.dev>
References: <576378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576378/commits/e34ea71af2955664fdc18c969d508a05ccf71724
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/static-server/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/static-server/package.nix b/pkgs/by-name/st/static-server/package.nix
index 5549cd27177a..5a789b19715d 100644
--- a/pkgs/by-name/st/static-server/package.nix
+++ b/pkgs/by-name/st/static-server/package.nix
@@ -8,6 +8,7 @@
   testers,
   static-server,
   replaceVars,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
@@ -57,6 +58,8 @@ buildGoModule (finalAttrs: {
     };
   };
 
+  passthru.updateScript = nix-update-script { };
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
