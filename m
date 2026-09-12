From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.28.0 -> 0.29.2
Date: Sat, 12 Sep 2026 02:48:31 +0000
Message-ID: <562455.patch.4d6af854f1cc@nixpkgs.nixlore.dev>
In-Reply-To: <562455@nixpkgs.nixlore.dev>
References: <562455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562455/commits/4d6af854f1cc29d75d9833978c2fee9e30c07174
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer
* changelog: https://github.com/juanfont/headscale/releases/tag/v0.29.2
* diff: https://github.com/juanfont/headscale/compare/v0.28.0...v0.29.2

Resolves: #534721
Supercedes: #534746
(cherry picked from commit 4d3d8455a83b91e61cc0a0c47d859d6d6ad5c27a)
---
 pkgs/by-name/he/headscale/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index 6eb54176001a..95c7c9e616d5 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -11,13 +11,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "headscale";
-  version = "0.28.0";
+  version = "0.29.2";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gR5kOFv4/+87mOhMYjejBMhZlrwYhABZpG0zjIL5vtI=";
+    hash = "sha256-zQ3dmb96fLhFwZjZUiifI73F+CRvDz6aiVafHaTuU/c=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'Commit:    "unknown"' 'Commit: "${finalAttrs.src.tag}"'
   '';
 
-  vendorHash = "sha256-jkeB9XUTEGt58fPOMpE4/e3+JQoMQTgf0RlthVBmfG0=";
+  vendorHash = "sha256-fzKyXNMw/2yAEhaTZu0n1NXatPO2IP0HFA2ey1vZIYM=";
 
   subPackages = [ "cmd/headscale" ];
 
@@ -76,6 +76,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       kradalby
       misterio77
+      debtquity
     ];
   };
 })
