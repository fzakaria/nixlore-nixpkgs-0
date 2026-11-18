From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/23] revanity-go: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:10 +0000
Message-ID: <590011.patch.d73de2f9b41d@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/d73de2f9b41d8ab13f8197d30f0ef0a5645cd5d7
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/re/revanity-go/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/revanity-go/package.nix b/pkgs/by-name/re/revanity-go/package.nix
index 97b0a99ac505..a9362132dc94 100644
--- a/pkgs/by-name/re/revanity-go/package.nix
+++ b/pkgs/by-name/re/revanity-go/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
 
   ldflags = [ "-s" ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Go implementation of Revanity, a Reticulum/LXMF vanity address generator";
