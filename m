From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] paseo: exclude node-pty build metadata
Date: Sun, 04 Oct 2026 19:52:49 +0000
Message-ID: <570256.patch.076ba936ee47@nixpkgs.nixlore.dev>
In-Reply-To: <570256@nixpkgs.nixlore.dev>
References: <570256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570256/commits/076ba936ee470da3e2d0fecc4e3b030e05f9d2ea
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids linking build time npm-deps to runtime closure.

Assisted-By: OpenAI Codex GPT-6.1 Sol
---
 pkgs/by-name/pa/paseo/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 1bd0a39ba89b..f2106405197a 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -72,7 +72,8 @@ buildNpmPackage (finalAttrs: {
     done < daemon-files.txt
 
     nodePty=packages/server/node_modules/node-pty
-    cp -a "$nodePty/build" "$out/lib/paseo/$nodePty/"
+    mkdir -p "$out/lib/paseo/$nodePty/build"
+    cp -a "$nodePty/build/Release" "$out/lib/paseo/$nodePty/build/"
 
     # Root package.json lets node resolve the workspace layout when the
     # CLI/server bin starts from $out.
