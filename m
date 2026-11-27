From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tome4: remove updateScript
Date: Fri, 27 Nov 2026 14:40:54 +0000
Message-ID: <594205.patch.134506204fd9@nixpkgs.nixlore.dev>
In-Reply-To: <594205@nixpkgs.nixlore.dev>
References: <594205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594205/commits/134506204fd977626be6b5d37bbf4598b5b5b121
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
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
