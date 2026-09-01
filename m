From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmstudio: 0.4.21.2 -> 0.4.23.1
Date: Tue, 01 Sep 2026 02:26:36 +0000
Message-ID: <558194.c5487880427@nixpkgs.nixlore.dev>
In-Reply-To: <558194@nixpkgs.nixlore.dev>
References: <558194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558194#issuecomment-5487880427
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to review it the build failed for me, this is what my agent reported:

lmstudio Darwin build failure on 0.4.23-1 update

## Problem

The aarch64-darwin build fails during installPhase with:

cp: missing destination file operand after '/nix/store/.../Applications'

Root cause: The 0.4.23-1 DMG changed its internal layout. The previous DMG placed LM Studio.app at the root of the HFS volume, so the glob *.app in darwin.nix matched it directly. The new DMG wraps the app bundle inside a versioned subdirectory:

LM Studio 0.4.23+1-arm64/
  └── LM Studio.app/
      └── Contents/...

Since *.app matches nothing at the top level, the shell passes the literal string *.app to cp, which then sees only one argument ($out/Applications) and aborts.

Patch
```patch
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -26,9 +26,20 @@
 
   installPhase = ''
     runHook preInstall
     mkdir -p $out/Applications
-    cp -r *.app $out/Applications
+    # The DMG may place the .app bundle either at the root or inside a
+    # versioned subdirectory (e.g. "LM Studio 0.4.23+1-arm64/").  Use a
+    # glob that handles both layouts.
+    local appBundle=""
+    for app in *.app */*.app; do
+      [ -d "$app" ] && appBundle="$app" && break
+    done
+    if [ -z "$appBundle" ]; then
+      echo "error: could not find any .app bundle in the unpacked DMG" >&2
+      exit 1
+    fi
+    cp -r "$appBundle" $out/Applications
 
     # Bypass the /Applications path check in the main index.js
```

The loop searches both *.app (old flat layout) and */*.app (new nested layout), so it is backward-compatible with any prior DMG structure. If no bundle is found, it fails with a clear error message instead of a cryptic cp failure.

## Test step

NIXPKGS_ALLOW_UNFREE=1 nix-build --impure -E \
  'with (import ./. { config.allowUnfree = true; }); lmstudio'

Build succeeds and produces the expected output:

/nix/store/ch5pn28sng7af6qimrjw56sw025x9gd0-lmstudio-0.4.23-1

Verification that the app bundle landed correctly:

$ ls result/Applications/
LM Studio.app

$ ls "result/Applications/LM Studio.app/Contents/MacOS/"
LM Studio
