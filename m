From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yafc-ce: use github releases for updateScript
Date: Sun, 29 Nov 2026 03:34:48 +0000
Message-ID: <594866.patch.97b841feb9b6@nixpkgs.nixlore.dev>
In-Reply-To: <594866@nixpkgs.nixlore.dev>
References: <594866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594866/commits/97b841feb9b61965adfa04f170945473fc54f4c3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ya/yafc-ce/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yafc-ce/package.nix b/pkgs/by-name/ya/yafc-ce/package.nix
index 9366657488bd..86a2dd92d21f 100644
--- a/pkgs/by-name/ya/yafc-ce/package.nix
+++ b/pkgs/by-name/ya/yafc-ce/package.nix
@@ -46,7 +46,8 @@ buildDotnetModule (finalAttrs: {
     SDL2_image
   ];
 
-  passthru.updateScript = nix-update-script { };
+  # upstream has stray tags like v.2.21.0
+  passthru.updateScript = nix-update-script { extraArgs = [ "--use-github-releases" ]; };
 
   meta = {
     description = "Powerful Factorio calculator/analyser that works with mods, Community Edition";
