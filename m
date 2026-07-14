From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: karere: need to manually set GST_PLUGIN_PATH_1_0 environment variable to make it not crash all the time and enable audio
Date: Tue, 14 Jul 2026 11:03:02 +0000
Message-ID: <539711.c4968441878@nixpkgs.nixlore.dev>
In-Reply-To: <539711@nixpkgs.nixlore.dev>
References: <539711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539711#issuecomment-4968441878
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `wrapGAppsHook4` already adds

```
$ cat $(which karere)
...
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/zvgn0q1ahbp13cgldwg98hp3r239yvqr-gstreamer-1.26.11/lib/gstreamer-1.0:/nix/store/1dvjqj8amffkmp0a99ch7c93bfcf65hp-gst-plugins-base-1.26.11/lib/gstreamer-1.0:/nix/store/wk6qv9hwg83pgff1ya73k2ymxxbaiwdk-gst-plugins-good-1.26.11/lib/gstreamer-1.0:/nix/store/7d32zxy1rw3wrqklxz86cs9fpxnncb5w-gst-plugins-bad-1.26.11/lib/gstreamer-1.0:/nix/store/h8f7r8sv33am7g1jw2p10rnb2839nwkj-gst-libav-1.26.11/lib/gstreamer-1.0' \
...
```

So it seems strange to me, that GST_PLUGIN_PATH_1_0 is also needed. Sadly I can not realy test this for other reasons. Strangly this is exactly how flare-signal and fractal handle the gst plugins and it works for me there...
