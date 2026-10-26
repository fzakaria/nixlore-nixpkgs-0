From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zen-browser: init at 1.23.4b
Date: Mon, 26 Oct 2026 00:31:37 +0000
Message-ID: <578360.r5646179512@nixpkgs.nixlore.dev>
In-Reply-To: <578360@nixpkgs.nixlore.dev>
References: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360#pullrequestreview-5646179512
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should be able to add `aarch64-darwin` (ie :: MacOS) support. I was unable to build the PR as is, but I tasked Claude Opus 5.5 to fix the issues and the `git diff` changes fixed the build.

it took a full day to build on my M1 Pro Mac tho, would be nice if this was faster ;-;

That said, I'm not sure if all of them belong here or if the fixes should be upstreamed.
```bash
 > git diff
diff --git a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
index ae6cc5f60468..61af73f0e948 100644
--- a/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
+++ b/pkgs/by-name/ze/zen-browser-unwrapped/package.nix
@@ -11,6 +11,7 @@
   pkg-config,
   python3,
   rustPlatform,
+  stdenv,
   vips,
 }:
 
@@ -74,6 +75,10 @@ let
       # The pinned Firefox source is supplied by Nix; builds cannot check the network.
       substituteInPlace node_modules/@zen-browser/surfer/dist/index.js \
         --replace-fail 'await (0, update_check_1.updateCheck)();' ""
+
+      # Zen ships firefox.icns; surfer regenerates it on Darwin with sips and iconutil.
+      substituteInPlace node_modules/@zen-browser/surfer/dist/commands/patches/branding-patch.js \
+        --replace-fail "if (process.platform == 'darwin') {" "if (false) {"
     '';
 
     buildPhase = ''
@@ -184,6 +189,7 @@ in
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
+        "aarch64-darwin"
       ];
       mainProgram = "zen";
     };
@@ -223,12 +229,19 @@ in
     preInstall = ''
       # Preserve the locale list when the shared builder's install target repackages.
       export MOZ_CHROME_MULTILOCALE="$(cat browser/locales/zen-locales)"
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # The default DMG format needs SetFile, which is unavailable in the sandbox.
+      # autoconf.mk sets MOZ_PKG_FORMAT, so override it as a make variable.
+      export MAKEFLAGS="MOZ_PKG_FORMAT=TAR"
+    ''
+    + ''
       MOZ_AUTOMATION=1 ./mach package-multi-locale --locales $MOZ_CHROME_MULTILOCALE
     ''
     + old.preInstall;
 
     installCheckPhase = old.installCheckPhase + ''
-      PYTHONPATH=python/mozbuild python - "$out/lib/zen" <<'PY'
+      PYTHONPATH=python/mozbuild python - "$resourceDir" <<'PY'
       import sys
       from pathlib import Path
       from mozpack.mozjar import JarReader

> nix-build -A zen-browser 
/nix/store/xs88zz03bgrrk9qpamgz5ys9rndaagyg-zen-browser-1.23.4b
```
I don't use zen browser, I just saw this on Twitter and thought I would help review. Seems like [the requirements to be listed as a maintainer is just to be able to respond to security PRs quickly](https://x.com/cafkafk/status/2114074663282479439). If it's acceptable to have someone who doesn't daily drive Zen then you can put me down. I'd like to think I'm pretty active around here, but def not as much as others :)
