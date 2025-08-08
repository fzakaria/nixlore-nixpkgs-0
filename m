From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] heroic: disable privateTmp
Date: Fri, 08 Aug 2025 20:56:17 +0000
Message-ID: <432098.patch.791ee7f07319@nixpkgs.nixlore.dev>
In-Reply-To: <432098@nixpkgs.nixlore.dev>
References: <432098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432098/commits/791ee7f0731909a8f9398ae4e77c216ca158b9df
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable privateTmp in the Steam runtime env wrapper so that Heroic does
not run multiple instances.

Closes #432037
---
 pkgs/by-name/he/heroic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/he/heroic/package.nix b/pkgs/by-name/he/heroic/package.nix
index 77dc9a494db8..d68acae65911 100644
--- a/pkgs/by-name/he/heroic/package.nix
+++ b/pkgs/by-name/he/heroic/package.nix
@@ -5,7 +5,7 @@
   extraLibraries ? pkgs: [ ],
 }:
 
-steam.buildRuntimeEnv {
+(steam.override { privateTmp = false; }).buildRuntimeEnv {
   pname = "heroic";
   inherit (heroic-unwrapped) version meta;
 
