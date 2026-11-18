From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] nanosaur: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:04 +0000
Message-ID: <590018.patch.30b581551186@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/30b58155118661589d1c28c14006cb638d3f0be9
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The release tags are v-prefixed (v1.2.3), so the bot stops with "Last tag 'v1.2.3' does not start with a digit". Pass tagPrefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/na/nanosaur/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nanosaur/package.nix b/pkgs/by-name/na/nanosaur/package.nix
index 1c013e87d160..a60568055473 100644
--- a/pkgs/by-name/na/nanosaur/package.nix
+++ b/pkgs/by-name/na/nanosaur/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     description = "Port of Nanosaur, a 1998 Macintosh game by Pangea Software, for modern operating systems";
