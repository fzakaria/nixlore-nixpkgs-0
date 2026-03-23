From: "Mirko Lenz" <mirko@mirkolenz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/53] claude-code: enable plugin updates
Date: Mon, 23 Mar 2026 07:09:24 +0000
Message-ID: <502444.patch.122d95d8a231@nixpkgs.nixlore.dev>
In-Reply-To: <502444@nixpkgs.nixlore.dev>
References: <502444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502444/commits/122d95d8a2318ea598e991b0a73318571a660251
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 998d0292a763f77fbec1e50f8913fd02c87c6bed)
---
 pkgs/by-name/cl/claude-code-bin/package.nix | 1 +
 pkgs/by-name/cl/claude-code/package.nix     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
index d8635c169508..a00308dc633f 100644
--- a/pkgs/by-name/cl/claude-code-bin/package.nix
+++ b/pkgs/by-name/cl/claude-code-bin/package.nix
@@ -49,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
+      --set-default FORCE_AUTOUPDATE_PLUGINS 1 \
       --set USE_BUILTIN_RIPGREP 0 \
       --prefix PATH : ${
         lib.makeBinPath (
diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
index e29c0b8cbb85..63a978b141a8 100644
--- a/pkgs/by-name/cl/claude-code/package.nix
+++ b/pkgs/by-name/cl/claude-code/package.nix
@@ -45,6 +45,7 @@ buildNpmPackage (finalAttrs: {
   postInstall = ''
     wrapProgram $out/bin/claude \
       --set DISABLE_AUTOUPDATER 1 \
+      --set-default FORCE_AUTOUPDATE_PLUGINS 1 \
       --set DISABLE_INSTALLATION_CHECKS 1 \
       --unset DEV \
       --prefix PATH : ${
