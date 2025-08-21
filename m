From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] moor: add cross package to tests
Date: Thu, 21 Aug 2025 21:27:41 +0000
Message-ID: <435670.patch.266fdd33fc8b@nixpkgs.nixlore.dev>
In-Reply-To: <435670@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670/commits/266fdd33fc8b887618b8e047eb31aba40cefbd4f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
index 961553ccca7e..1841e54fabcc 100644
--- a/pkgs/by-name/mo/moor/package.nix
+++ b/pkgs/by-name/mo/moor/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   installShellFiles,
   nix-update-script,
+  pkgsCross,
   versionCheckHook,
 }:
 
@@ -37,6 +38,7 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru = {
+    tests.cross-aarch64 = pkgsCross.aarch64-multiplatform.moor;
     updateScript = nix-update-script { };
   };
 
