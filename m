From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] bullshit: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:08 +0000
Message-ID: <590011.patch.99e246584d98@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/99e246584d98a5f7d73078e68882e5d76edb8528
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/bu/bullshit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bullshit/package.nix b/pkgs/by-name/bu/bullshit/package.nix
index 071c529c6754..678dc4247893 100644
--- a/pkgs/by-name/bu/bullshit/package.nix
+++ b/pkgs/by-name/bu/bullshit/package.nix
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation {
     runHook postFixup
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Nonsense phrase generator";
