From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tome4: remove updateScript
Date: Sun, 29 Nov 2026 15:18:20 +0000
Message-ID: <595080.patch.308bf4208452@nixpkgs.nixlore.dev>
In-Reply-To: <595080@nixpkgs.nixlore.dev>
References: <595080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595080/commits/308bf42084520d97b4540579aef25b4d7b59e8c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 134506204fd977626be6b5d37bbf4598b5b5b121)
---
 pkgs/by-name/to/tome4/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/to/tome4/package.nix b/pkgs/by-name/to/tome4/package.nix
index 5a414b839d25..dc9bcbb38ecd 100644
--- a/pkgs/by-name/to/tome4/package.nix
+++ b/pkgs/by-name/to/tome4/package.nix
@@ -17,7 +17,6 @@
   SDL2_ttf,
   libx11,
   xorgproto,
-  nix-update-script,
 }:
 
 let
@@ -129,13 +128,6 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "tome-(.*)"
-    ];
-  };
-
   meta = {
     description = "Tales of Maj'eyal (rogue-like game)";
     mainProgram = "tome4";
