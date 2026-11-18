From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] org-freedesktop-filemanager1-common: fix updateScript to follow the branch
Date: Wed, 18 Nov 2026 17:49:09 +0000
Message-ID: <590011.patch.ff41ad4f3da9@nixpkgs.nixlore.dev>
In-Reply-To: <590011@nixpkgs.nixlore.dev>
References: <590011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590011/commits/ff41ad4f3da9e2a9283574a346cb1f5f3f29ffeb
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is pinned to a commit (0-unstable-DATE) and the repository has no tags, so nix-update-script without arguments stops with "Please specify the version" and the update bot skips it. Pass --version=branch. No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix b/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
index fa7f9e80269d..714176368b9a 100644
--- a/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
+++ b/pkgs/by-name/or/org-freedesktop-filemanager1-common/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Using File Manager DBus Interface to open file manager and hover over file(s)/folder(s)";
