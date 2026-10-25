From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headscale: 0.29.3 -> 0.29.6
Date: Sun, 25 Oct 2026 18:00:38 +0000
Message-ID: <578921.patch.b1fc528b70bd@nixpkgs.nixlore.dev>
In-Reply-To: <578921@nixpkgs.nixlore.dev>
References: <578921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578921/commits/b1fc528b70bd945a230877d2cf08617ac5cf3555
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

addresses eMudhra intermediate key compromise

* diff: https://github.com/juanfont/headscale/compare/v0.29.3...v0.29.6
* changelog: https://github.com/juanfont/headscale/releases/tag/v0.29.3
* use `buildGo127Module` temporarily since `buildGoModule` waiting for
  staging cycle to complete (it uses `1.26.10`)

Related: #576485
(cherry picked from commit 8544a89fdbf2cf0ad9da7a6cfb02e4b28c2c3a86)
---
 pkgs/by-name/he/headscale/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/he/headscale/package.nix b/pkgs/by-name/he/headscale/package.nix
index f2ecaace7199..8497df24c3ae 100644
--- a/pkgs/by-name/he/headscale/package.nix
+++ b/pkgs/by-name/he/headscale/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   installShellFiles,
   iana-etc,
@@ -9,15 +9,15 @@
   postgresql,
   stdenv,
 }:
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "headscale";
-  version = "0.29.3";
+  version = "0.29.6";
 
   src = fetchFromGitHub {
     owner = "juanfont";
     repo = "headscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ddJHSEqZd++JeG3UjUwzw7i45FlZYggUwhEG/tDkq0s=";
+    hash = "sha256-KWsoNZTbsv1MqmBKrClmk/QcU8Xll5a+AZvTApipX20=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
       --replace-fail 'Commit:    "unknown"' 'Commit: "${finalAttrs.src.tag}"'
   '';
 
-  vendorHash = "sha256-fzKyXNMw/2yAEhaTZu0n1NXatPO2IP0HFA2ey1vZIYM=";
+  vendorHash = "sha256-aDP2N3EUPeXZWAvlFHWxsGUZTtVGFtcT+Lul1PnGwT4=";
 
   subPackages = [ "cmd/headscale" ];
 
