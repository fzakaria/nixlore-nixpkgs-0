From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/23] mighty-mike: fix updateScript to strip the v tag prefix
Date: Wed, 18 Nov 2026 18:19:03 +0000
Message-ID: <590018.patch.a9c479d3e650@nixpkgs.nixlore.dev>
In-Reply-To: <590018@nixpkgs.nixlore.dev>
References: <590018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590018/commits/a9c479d3e650da1c61aad7cdae09e69c9acf3a4c
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstableGitUpdater uses the nearest git tag as the version prefix and fails unless it starts with a digit. The release tags are v-prefixed (v1.2.3), so the bot stops with "Last tag 'v1.2.3' does not start with a digit". Pass tagPrefix = "v". No derivation change.

Assisted-by: Claude Code
---
 pkgs/by-name/mi/mighty-mike/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
index 7a9dde75e34b..1159d1d25079 100644
--- a/pkgs/by-name/mi/mighty-mike/package.nix
+++ b/pkgs/by-name/mi/mighty-mike/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = unstableGitUpdater { tagPrefix = "v"; };
 
   meta = {
     description = "Port of Mighty Mike, a 1995 Macintosh game by Pangea Software, for modern operating systems";
