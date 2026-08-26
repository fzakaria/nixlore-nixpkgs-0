From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trailbase: use GitHub releases for update script
Date: Wed, 26 Aug 2026 16:32:29 +0000
Message-ID: <556778.patch.769c73a7e4d8@nixpkgs.nixlore.dev>
In-Reply-To: <556778@nixpkgs.nixlore.dev>
References: <556778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556778/commits/769c73a7e4d8e908e737d4f708a0e08ad2b47fd6
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update ranked git tags by semver and picked leftover
workflow-test tags (v0.123.3; commit messages "Foo"/"BAZ")
that have no GitHub release. --use-github-releases follows
trailbaseio/trailbase releases instead.

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/tr/trailbase/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
index 2ca06a58f780..34acc80e873b 100644
--- a/pkgs/by-name/tr/trailbase/package.nix
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -107,7 +107,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       imports = [ (lib.modules.importApply ./service.nix { }) ];
       trailbase.package = lib.mkDefault finalAttrs.finalPackage;
     };
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
   };
 
   meta = {
