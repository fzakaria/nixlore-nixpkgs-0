From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] libxcrypt.tests.passthruMatches: run python with -P
Date: Tue, 17 Nov 2026 18:55:51 +0000
Message-ID: <589612.patch.431238d7b41e@nixpkgs.nixlore.dev>
In-Reply-To: <589612@nixpkgs.nixlore.dev>
References: <589612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589612/commits/431238d7b41e45d9ec4d4c719f88ef0cd48520f8
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python puts the directory of the script at the front of sys.path.
The script is a file at the root of the store, so sys.path[0] is /nix/store.
The first import then lists all of /nix/store.
In some sandboxes, that listing takes many minutes.
The -P flag tells Python not to add the script directory to sys.path.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/libraries/libxcrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
index 056a2cbd946a..f544316ae51e 100644
--- a/pkgs/development/libraries/libxcrypt/default.nix
+++ b/pkgs/development/libraries/libxcrypt/default.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
       inherit (nixosTests) login shadow;
 
       passthruMatches = runCommand "libxcrypt-test-passthru-matches" { } ''
-        ${python3.interpreter} "${./check_passthru_matches.py}" ${
+        ${python3.interpreter} -P "${./check_passthru_matches.py}" ${
           lib.escapeShellArgs (
             [
               finalAttrs.src
