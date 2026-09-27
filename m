From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk_4_1: Tauri app renders incorrectly
Date: Sun, 27 Sep 2026 11:19:10 +0000
Message-ID: <539384.c5855363557@nixpkgs.nixlore.dev>
In-Reply-To: <539384@nixpkgs.nixlore.dev>
References: <539384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539384#issuecomment-5855363557
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built the upstream package (https://github.com/readest/readest/commit/8d76d3fc1f0e26f8c5dbe1fc343f9d69256eefc2) and I can't reproduce this. Here are the steps I followed:

```shellSession
$ git clone https://github.com/readest/readest
$ cd readest
$ git checkout 8d76d3fc1f0e26f8c5dbe1fc343f9d69256eefc2
``` 

After this, I tried to `nix develop`, but there were some missing dependencies from `commonBuildInputs`, so I added them:

```patch
Subject: [PATCH] fix(nix): add missing devshell deps

---
 flake.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/flake.nix b/flake.nix
index 545c2426a..b19828927 100644
--- a/flake.nix
+++ b/flake.nix
@@ -72,19 +72,28 @@
           ];
 
           commonBuildInputs = with pkgs; [
+            alsa-lib
             at-spi2-atk
             atkmm
             cairo
+            cups.lib
+            dbus.lib
             fontconfig
             freetype
             gdk-pixbuf
             glib
             gtk3
             harfbuzz
+            libgbm
             librsvg
             libsoup_3
+            libxcb
+            libxkbcommon
+            nspr
+            nss
             openssl
             pango
+            udev
             zlib
 
             gst_all_1.gstreamer
-- 
2.54.0
```

Afterwards I could successfully enter the shell and build the package:

```shellSession
$ nix develop
$ pnpm tauri dev
```

The result looks like what is expected and the package still uses `webkitgtk_4_1`.

@dastarruer could you try to reproduce with these steps?
