From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `codexia`, `codexia-web`: init at 0.26.0
Date: Sat, 04 Apr 2026 18:49:15 +0000
Message-ID: <502999.c4187572817@nixpkgs.nixlore.dev>
In-Reply-To: <502999@nixpkgs.nixlore.dev>
References: <502999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502999#issuecomment-4187572817
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and from the user perspective most will use either web-only or desktop, not both.

That makes sense. I just looked over the source again. And the last time https://github.com/milisp/codexia/blob/102942b7f972824dba351c2c151f80ee605a7fad/src-tauri/Cargo.toml#L19 was `gui = ["tauri", "web"]`. That's why I suggested the `webOnly` option.


> @delafthi what do you mean by duplication?

```diff
--- codexia.nix 2026-04-04 20:39:05.880558786 +0200
+++ codexia-web.nix     2026-04-04 20:39:35.500253737 +0200
@@ -1,14 +1,16 @@
-codexia = rustPlatform.buildRustPackage (
+codexia-web = rustPlatform.buildRustPackage (
   finalAttrs:
   commonArgs
   // {
-    pname = "codexia";
+    pname = "codexia-web";

+    buildNoDefaultFeatures = true;
+    buildFeatures = [ "web" ];
+
     nativeBuildInputs = [
       bun
-      cargo-tauri.hook
       jq
       makeWrapper
       moreutils
       nodejs
       pkg-config
@@ -15,34 +17,29 @@
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
+    ];

     buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
       dbus
       openssl
-      webkitgtk_4_1
     ];

-    preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-      gappsWrapperArgs+=(
-        --prefix PATH : "${lib.makeBinPath [ desktop-file-utils ]}"
-      )
+    preBuild = ''
+      bun run build
     '';

-    tauriBuildFlags = [ "--no-sign" ];
+    postInstall = ''
+      mkdir -p $out/dist
+      cp -r dist/. $out/dist/
+      mv $out/bin/codexia $out/bin/codexia-web
+    '';

-    postInstall =
-      lib.optionalString stdenv.hostPlatform.isDarwin ''
-        mkdir -p $out/bin
-        makeWrapper $out/Applications/codexia.app/Contents/MacOS/codexia $out/bin/codexia
-      ''
-      + ''
-        mkdir -p $out/dist
-        cp -r dist/. $out/dist/
-      '';
+    postFixup = ''
+      wrapProgram $out/bin/codexia-web \
+        --prefix PATH : "${lib.makeBinPath [ codex ]}"
+    '';

     meta = commonMeta // {
-      description = "Desktop workspace and headless server for Codex CLI and Claude Code";
-      mainProgram = "codexia";
-      platforms = cargo-tauri.hook.meta.platforms;
+      description = "Headless Codexia web server for Codex CLI and Claude Code";
+      mainProgram = "codexia-web";
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
     };
   }
 )
```

 Maybe just a matter of taste, but for me it seems that `codexia` extends (in terms of steps and dependencies) `codexia-web` without the `preBuild` step, no rename in `postInstall`, and different `meta`. Then, everything could be served from one file. Nevertheless, maybe it's just me nitpicking - It shouldn't be a blocker. 

One question though: shouldn't this package also add `claude-code` to `PATH`? According to the description it also interacts with that.

> Codexia is a Tauri v2 app for Codex CLI + Claude Code — combining agent workflows, an IDE-like editor, a headless web server, and a prompt notepad in one workspace.
