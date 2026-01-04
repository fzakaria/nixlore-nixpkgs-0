From: "John Ferguson" <john@johnkferguson.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-clasp: fix postInstall rm on missing symlinks
Date: Sun, 04 Jan 2026 20:59:28 +0000
Message-ID: <476952.patch.9f0290b050ab@nixpkgs.nixlore.dev>
In-Reply-To: <476952@nixpkgs.nixlore.dev>
References: <476952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476952/commits/9f0290b050ab2e90d955344704f00a398611f9d8
X-GitHub-Login: johnkferguson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `rm -f` instead of `rm` to handle cases where npm prune has
already removed the sshpk symlinks before postInstall runs.
---
 pkgs/by-name/go/google-clasp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-clasp/package.nix b/pkgs/by-name/go/google-clasp/package.nix
index 3fd93c28c410..0d25b0155642 100644
--- a/pkgs/by-name/go/google-clasp/package.nix
+++ b/pkgs/by-name/go/google-clasp/package.nix
@@ -19,9 +19,9 @@ buildNpmPackage rec {
 
   # `npm run build` tries installing clasp globally
   npmBuildScript = [ "compile" ];
-  # Remove dangling symlink of a dependency
+  # Remove dangling symlinks if they exist (npm prune may have already removed them)
   postInstall = ''
-    rm $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
+    rm -f $out/lib/node_modules/@google/clasp/node_modules/.bin/sshpk-{verify,sign,conv}
   '';
 
   meta = {
