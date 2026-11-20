From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] git-sync: fix update script to use --version=branch
Date: Fri, 20 Nov 2026 21:40:55 +0000
Message-ID: <591016.patch.1c4a28f6e49d@nixpkgs.nixlore.dev>
In-Reply-To: <591016@nixpkgs.nixlore.dev>
References: <591016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591016/commits/1c4a28f6e49de18a092b5df0dc925eb0b03a96af
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update-script needs to be explicitly told that this is
an unstable/rolling-release package via the --version=branch flag.
---
 pkgs/by-name/gi/git-sync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 5f0f274d88ea..fe869a188a09 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation {
     '';
 
   passthru = {
-    updateScript = nix-update-script { };
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
   };
 
   meta = {
