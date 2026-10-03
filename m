From: "Patrik Keller" <git@pkel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: fix runtime packaging
Date: Sat, 03 Oct 2026 19:35:53 +0000
Message-ID: <569937.patch.9da4ea44a5ed@nixpkgs.nixlore.dev>
In-Reply-To: <569937@nixpkgs.nixlore.dev>
References: <569937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569937/commits/9da4ea44a5ed959822ec66a2bce3bf38f658eb44
X-GitHub-Login: pkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Install the dynamically resolved server export and copy only node-pty's runtime addon, avoiding the npm cache reference in the runtime closure.
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 1bd0a39ba89b..d45f6cc09e6b 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -70,9 +70,13 @@ buildNpmPackage (finalAttrs: {
       mkdir -p "$out/lib/paseo/$(dirname "$path")"
       cp -a "$path" "$out/lib/paseo/$path"
     done < daemon-files.txt
+    mkdir -p "$out/lib/paseo/packages/server/dist/server/server"
+    cp packages/server/dist/server/server/exports.js \
+      "$out/lib/paseo/packages/server/dist/server/server/exports.js"
 
     nodePty=packages/server/node_modules/node-pty
-    cp -a "$nodePty/build" "$out/lib/paseo/$nodePty/"
+    mkdir -p "$out/lib/paseo/$nodePty/build"
+    cp -a "$nodePty/build/Release" "$out/lib/paseo/$nodePty/build/"
 
     # Root package.json lets node resolve the workspace layout when the
     # CLI/server bin starts from $out.
