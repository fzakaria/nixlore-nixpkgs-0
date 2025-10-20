From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/45] fetchDenoDeps: fix usage script in docs
Date: Mon, 20 Oct 2025 16:53:31 +0000
Message-ID: <453904.patch.8fb60294ea97@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/8fb60294ea977d152bca7daf44648afb40740918
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/javascript.section.md | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index b6386301493d..34d173836924 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -939,7 +939,8 @@ stdenv.mkDerivation (finalAttrs: {
         src = ./path/to/project/src;
         buildPhase = ''
           # copy the deps to the required location
-          cp -r --no-preserve=mode ${my-deps.denoDeps}/* ./
+          cp -r --no-preserve=mode ${my-deps.denoDeps}/.deno ./
+          cp -r --no-preserve=mode ${my-deps.denoDeps}/vendor ./
 
           # Now you can run the project using deps
           # you need to activate [deno's vendor feature](https://docs.deno.com/runtime/fundamentals/modules/#vendoring-remote-modules)
@@ -957,7 +958,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     ```sh
     nix-build ./default.nix -A my-deps.denoDeps
-    cp -r --no-preserve=mode ./result/* ./
+    cp -r --no-preserve=mode ./result/.deno ./
+    cp -r --no-preserve=mode ./result/vendor ./
     DENO_DIR=./.deno deno run --cached-only --frozen --vendor ./main.ts
     ```
 
