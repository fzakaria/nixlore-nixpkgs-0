From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] roborev: fix up various package attributes
Date: Mon, 02 Mar 2026 15:36:07 +0000
Message-ID: <495870.patch.1c4e545ed992@nixpkgs.nixlore.dev>
In-Reply-To: <495870@nixpkgs.nixlore.dev>
References: <495870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495870/commits/1c4e545ed9924e7c4976f3bdb2f72629f4c48a53
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nikolay Korotkiy <sikmir@disroot.org>
---
 pkgs/by-name/ro/roborev/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/roborev/package.nix b/pkgs/by-name/ro/roborev/package.nix
index 7a1d618b9978..bfc08950b36b 100644
--- a/pkgs/by-name/ro/roborev/package.nix
+++ b/pkgs/by-name/ro/roborev/package.nix
@@ -6,7 +6,6 @@
   git,
   installShellFiles,
   testers,
-  roborev,
 }:
 
 buildGoModule (finalAttrs: {
@@ -42,8 +41,8 @@ buildGoModule (finalAttrs: {
   '';
 
   passthru.tests.version = testers.testVersion {
-    package = roborev;
-    command = "roborev version";
+    package = finalAttrs.finalPackage;
+    command = "${finalAttrs.meta.mainProgram} version";
     version = "v${finalAttrs.version}";
   };
 
