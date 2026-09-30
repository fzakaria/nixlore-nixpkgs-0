From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] paseo: build and install native pty addon
Date: Wed, 30 Sep 2026 12:08:15 +0000
Message-ID: <568614.patch.0aeaeb2253c1@nixpkgs.nixlore.dev>
In-Reply-To: <568614@nixpkgs.nixlore.dev>
References: <568614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568614/commits/0aeaeb2253c1caf08203277a43528dea434f9b5c
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error at runtime and terminal capability.

Assisted-By: OpenAI Codex GPT-6 Sol
---
 pkgs/by-name/pa/paseo/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 8196f8a5614f..708c2de122c4 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -49,8 +49,8 @@ buildNpmPackage (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
-    # Rebuild only node-pty (native addon for terminal emulation)
-    npm rebuild node-pty
+    npm_config_build_from_source=true npm_config_nodedir=${finalAttrs.nodejs} \
+      npm rebuild node-pty --workspace @getpaseo/server
 
     npm run build:server
     npm run build:daemon-web-ui
@@ -71,6 +71,9 @@ buildNpmPackage (finalAttrs: {
       cp -a "$path" "$out/lib/paseo/$path"
     done < daemon-files.txt
 
+    nodePty=packages/server/node_modules/node-pty
+    cp -a "$nodePty/build" "$out/lib/paseo/$nodePty/"
+
     # Root package.json lets node resolve the workspace layout when the
     # CLI/server bin starts from $out.
     cp package.json $out/lib/paseo/
