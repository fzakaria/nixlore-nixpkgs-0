From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] music-assistant: build librespot fork
Date: Sun, 05 Oct 2025 17:58:56 +0000
Message-ID: <447147.rc2404594971@nixpkgs.nixlore.dev>
In-Reply-To: <447147.r3302477525@nixpkgs.nixlore.dev>
References: <447147@nixpkgs.nixlore.dev> <447147.r3302477525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447147#discussion_r2404594971
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -5,7 +5,9 @@
>    ffmpeg-headless,
>    nixosTests,
>    replaceVars,
> +  callPackage,
>    providers ? [ ],
> +  withSpotifySupport ? false,

Please undo the `withSpotifySupport` override logic. This breaks the current `cfg.providers` API in `nixos/modules/services/audio/music-assistant.nix` and has some additional downsides like having to re-compile `music-assistant` to enable Spotify support.

`pkgs/by-name/mu/music-assistant/librespot.patch` is empty by mistake in #434752.

You can fix this by using the following patch instead:

```diff
diff --git a/music_assistant/providers/spotify/helpers.py b/music_assistant/providers/spotify/helpers.py
index 8b6c4e78f5f3f64c9dc6206028177c99ed0542ed..25ed6e468b393d2da74167e3c2ac4bdcd2e2699e 100644
--- a/music_assistant/providers/spotify/helpers.py
+++ b/music_assistant/providers/spotify/helpers.py
@@ -4,6 +4,7 @@ from __future__ import annotations
 
 import os
 import platform
+from shutil import which
 
 from music_assistant.helpers.process import check_output
 
@@ -20,12 +21,8 @@ async def get_librespot_binary() -> str:
         except OSError:
             return None
 
-    base_path = os.path.join(os.path.dirname(__file__), "bin")
-    system = platform.system().lower().replace("darwin", "macos")
-    architecture = platform.machine().lower()
-
     if bridge_binary := await check_librespot(
-        os.path.join(base_path, f"librespot-{system}-{architecture}")
+        which("librespot")
     ):
         return bridge_binary
 
```
