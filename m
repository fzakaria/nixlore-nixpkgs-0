From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: readest: edge tts not working
Date: Sun, 09 Nov 2025 20:13:37 +0000
Message-ID: <460101.c3508797652@nixpkgs.nixlore.dev>
In-Reply-To: <460101@nixpkgs.nixlore.dev>
References: <460101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460101#issuecomment-3508797652
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to run the appimage with `appimage-run Readest_0.9.91_amd64_linux.AppImage`, but I am unable to get it to not spit out the following errors once enabling the tts mode (and crashing):
```
(WebKitWebProcess:177768): GStreamer-WARNING **: 21:11:24.919: External plugin loader failed. This most likely means that the plugin loader helper binary was not found or could not be run. You might need to set the GST_PLUGIN_SCANNER environment variable if your setup is unusual. This should normally not be required though.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:177768): GLib-GObject-WARNING **: 21:11:24.938: invalid (NULL) pointer instance

(WebKitWebProcess:177768): GLib-GObject-CRITICAL **: 21:11:24.938: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```

I tried to open a nix shell with: `nix-shell -p appimage-run`
and because I saw that in the package I also tried it with all dependencies:
```
nix-shell -p appimage-run gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-good
    gst_all_1.gst-plugins-bad
    cargo-tauri.hook
    nodejs
    pnpm_9.configHook
    pkg-config
    wrapGAppsHook3
    autoPatchelfHook
    moreutils
    jq
    webkitgtk_4_1
    gtk3
    librsvg
    openssl
```
