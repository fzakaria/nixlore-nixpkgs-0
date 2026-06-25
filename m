From: =?utf-8?q?Andreas_L=C3=B6sel?= <andreas.loesel@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: stage modules as a writable copy so background blur works
Date: Thu, 25 Jun 2026 22:57:54 +0000
Message-ID: <535418.patch.3db3882b2451@nixpkgs.nixlore.dev>
In-Reply-To: <535418@nixpkgs.nixlore.dev>
References: <535418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535418/commits/3db3882b24515238076b484ed833cdc8575e09bd
X-GitHub-Login: loeffner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discord's background blur / virtual backgrounds run MediaPipe's
selfie-segmentation model from the discord_voice module. The native voice
engine opens the bundled .tflite model read-write (O_RDWR), which fails
with EACCES because the modules directory is symlinked into the read-only
Nix store; the segmentation graph then errors on every frame and the
camera renders fully black.

On Linux, stage the modules directory as a writable copy instead of a
store symlink. The whole tree is copied rather than only discord_voice so
that Discord's native module boundary check still sees a single real
module root (#580512). The copy is reused until the store path changes.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/di/discord/package.nix | 43 ++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/di/discord/package.nix b/pkgs/by-name/di/discord/package.nix
index c283b7ca8057..5ec4692e0aac 100644
--- a/pkgs/by-name/di/discord/package.nix
+++ b/pkgs/by-name/di/discord/package.nix
@@ -90,13 +90,42 @@ let
   # Link the whole directory so Discord's native module boundary check sees
   # the same real path for the module root and the modules it contains
   # See https://github.com/NixOS/nixpkgs/issues/580512
-  stageModules = writeShellScript "discord-stage-modules" ''
-    store_modules="$1"
-    modules_dir="${configDir}/${version}/modules"
-    rm -rf "$modules_dir"
-    mkdir -p "$(dirname "$modules_dir")"
-    ln -s "$store_modules" "$modules_dir"
-  '';
+  #
+  # On Linux the tree is staged as a writable copy instead of a symlink:
+  # discord_voice bundles MediaPipe's selfie-segmentation `.tflite` models,
+  # which the native voice engine opens read-write (O_RDWR). In the read-only
+  # store that open fails with EACCES, so background blur / virtual
+  # backgrounds render a black camera image. The whole tree is copied (not
+  # just discord_voice) to keep a single real module root for the boundary
+  # check above. The copy is reused until the store path changes.
+  stageModules = writeShellScript "discord-stage-modules" (
+    ''
+      store_modules="$1"
+      modules_dir="${configDir}/${version}/modules"
+    ''
+    + (
+      if isLinux then
+        ''
+          stamp="$modules_dir.nix-store-path"
+          if [ -d "$modules_dir" ] && [ ! -L "$modules_dir" ] \
+            && [ "$(cat "$stamp" 2>/dev/null)" = "$store_modules" ]; then
+            exit 0
+          fi
+          rm -rf "$modules_dir" "$modules_dir.tmp" "$stamp"
+          mkdir -p "$(dirname "$modules_dir")"
+          cp -R "$store_modules" "$modules_dir.tmp"
+          chmod -R u+w "$modules_dir.tmp"
+          mv "$modules_dir.tmp" "$modules_dir"
+          printf '%s\n' "$store_modules" > "$stamp"
+        ''
+      else
+        ''
+          rm -rf "$modules_dir"
+          mkdir -p "$(dirname "$modules_dir")"
+          ln -s "$store_modules" "$modules_dir"
+        ''
+    )
+  );
 
   disableBreakingUpdates =
     runCommand "disable-breaking-updates.py"
