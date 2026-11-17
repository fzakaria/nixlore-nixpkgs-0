From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluux-messenger: 0.18.2 -> 0.18.3
Date: Tue, 17 Nov 2026 14:37:41 +0000
Message-ID: <589408.c6951167078@nixpkgs.nixlore.dev>
In-Reply-To: <589408@nixpkgs.nixlore.dev>
References: <589408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589408#issuecomment-6951167078
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin patch

```diff
diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index 92f67c9447..bbb2d1e3fb 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -49,7 +49,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace ${finalAttrs.cargoRoot}/tauri.macos.conf.json \
-      --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs'
+      --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs' \
+      --replace-fail 'node scripts/tauri-macos-widgets.mjs' 'node apps/fluux/scripts/tauri-macos-widgets.mjs'
     substituteInPlace apps/fluux/scripts/tauri-macos-share.mjs \
       --replace-fail "run('/usr/bin/xcrun', ['swiftc'," "run('swiftc', [" \
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
```
