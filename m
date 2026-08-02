From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] omniroute: add optional playwright chromium browser
Date: Sun, 02 Aug 2026 15:31:33 +0000
Message-ID: <548454.patch.a256277d436e@nixpkgs.nixlore.dev>
In-Reply-To: <548454@nixpkgs.nixlore.dev>
References: <548454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548454/commits/a256277d436eaffe2cace0c61f50b82e98fab963
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some model provider implementations require a chromium browser for
playwright, e.g. Cloudflare AI Playground. This commit uses the nixpkgs
playwright version and makes the packaged playwright chromium available.

Assisted-by: opencode + claude-opus-5
---
 pkgs/by-name/om/omniroute/package.nix | 39 +++++++++++++++++++++++----
 1 file changed, 34 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 352d0eef9fa9..534c72f1bfef 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -7,6 +7,14 @@
   bun,
   makeWrapper,
   nodejs,
+  stdenv,
+  playwright-driver,
+  playwright-test,
+  # Some providers (e.g. the Cloudflare AI Playground, Gemini web and the
+  # ChatGPT web executors) drive a headless Chromium via Playwright. Upstream
+  # expects `npx playwright install`, which cannot work in the sandbox, so the
+  # nixpkgs Playwright and its matching browsers are wired in instead.
+  withBrowser ? lib.meta.availableOn stdenv.hostPlatform playwright-driver,
   nix-update-script,
 }:
 
@@ -51,6 +59,16 @@ buildNpmPackage (finalAttrs: {
     rm -r @omniroute/opencode-plugin
   '';
 
+  # Playwright only launches browsers matching the revisions pinned in its own
+  # browsers.json, so replace the locked copy with the nixpkgs one, for which
+  # playwright-driver provides the browsers.
+  preBuild = ''
+    for pkg in playwright playwright-core; do
+      rm -r "node_modules/$pkg"
+      cp -r --no-preserve=mode ${playwright-test}/lib/node_modules/$pkg "node_modules/$pkg"
+    done
+  '';
+
   nativeBuildInputs = [
     pkg-config
     bun
@@ -67,13 +85,24 @@ buildNpmPackage (finalAttrs: {
     # Remove broken symlinks
     find "$out" -xtype l -print -delete
 
+    # Replace playwright in the output (after npm pack) again
+    for pkg in playwright playwright-core; do
+      rm -r "$out/lib/node_modules/omniroute/node_modules/$pkg"
+      ln -s ${playwright-test}/lib/node_modules/$pkg "$out/lib/node_modules/omniroute/node_modules/$pkg"
+    done
+
     # Provide required runtime binaries
     wrapProgram $out/bin/omniroute \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          nodejs
-        ]
-      }
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]} ${lib.optionalString withBrowser ''
+        \
+             --set-default PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD 1 \
+             --set-default PLAYWRIGHT_BROWSERS_PATH ${
+               playwright-driver.browsers.override {
+                 withFirefox = false;
+                 withWebkit = false;
+                 withFfmpeg = false;
+               }
+             }''}
   '';
 
   passthru.updateScript = nix-update-script { };
