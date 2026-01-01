From: "Ai-Ya-Ya" <spg2500@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] haskellPackages.svgone: jailbreak
Date: Thu, 01 Jan 2026 15:30:21 +0000
Message-ID: <475922.patch.9ddef6a59861@nixpkgs.nixlore.dev>
In-Reply-To: <475922@nixpkgs.nixlore.dev>
References: <475922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475922/commits/9ddef6a598613121516b940325092b02ac45de3c
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/georgefst/svgone/pull/3
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f7d4168f56bc..56e039e8176b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2519,6 +2519,10 @@ with haskellLib;
     doJailbreak
   ];
 
+  # too strict bounds on extra < 1.8
+  # https://github.com/georgefst/svgone/pull/3
+  svgone = doJailbreak super.svgone;
+
   # 2026-01-06: unbreak and modernize to GHC 9.10.3
   reanimate-svg = overrideCabal (drv: {
     # patching doesn't actually move files, need to do manually
