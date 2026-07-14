From: "thomas725" <thomas725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: karere: need to manually set GST_PLUGIN_PATH_1_0 environment variable to make it not crash all the time and enable audio
Date: Tue, 14 Jul 2026 07:35:01 +0000
Message-ID: <539711.c4966523012@nixpkgs.nixlore.dev>
In-Reply-To: <539711@nixpkgs.nixlore.dev>
References: <539711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539711#issuecomment-4966523012
X-GitHub-Login: thomas725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's not enough to have as buildInputs? No idea what's going on here sorry. Does it work for you? For me it crashes when I switch to a chat that contains a video:
```log
GStreamer element appsink not found. Please install it.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:2): GLib-GObject-CRITICAL **: 08:55:41.402: invalid (NULL) pointer instance

(WebKitWebProcess:2): GLib-GObject-CRITICAL **: 08:55:41.402: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
[2026-07-14T06:55:59Z ERROR karere::window::imp] Web process for account 'default' crashed
```

I've managed to workaround this issue on my machine by using this wrapper:
```nix
  karere-wrapped = pkgs.stdenv.mkDerivation {
    pname = "karere-with-gst-plugins";
    version = pkgsUnstable.karere.version;
    dontUnpack = true;

    nativeBuildInputs = [ pkgs.makeBinaryWrapper ];

    installPhase = ''
      mkdir -p $out/bin
      makeBinaryWrapper ${pkgsUnstable.karere}/bin/karere $out/bin/karere \
        --set GST_DEBUG 3 \
        --prefix GST_PLUGIN_PATH_1_0 ':' '${pkgs.gst_all_1.gstreamer}/lib/gstreamer-1.0' \
        --prefix GST_PLUGIN_PATH_1_0 ':' '${pkgs.gst_all_1.gst-plugins-base}/lib/gstreamer-1.0' \
        --prefix GST_PLUGIN_PATH_1_0 ':' '${pkgs.gst_all_1.gst-plugins-good}/lib/gstreamer-1.0' \
        --prefix GST_PLUGIN_PATH_1_0 ':' '${pkgs.gst_all_1.gst-plugins-bad}/lib/gstreamer-1.0' \
        --prefix GST_PLUGIN_PATH_1_0 ':' '${pkgs.gst_all_1.gst-libav}/lib/gstreamer-1.0'
    '';
  };
```
