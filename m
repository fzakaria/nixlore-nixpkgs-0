From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: karere: whatsapp QR login not working on Plasma 6
Date: Sat, 08 Aug 2026 04:09:08 +0000
Message-ID: <516894.c5224431022@nixpkgs.nixlore.dev>
In-Reply-To: <516894@nixpkgs.nixlore.dev>
References: <516894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516894#issuecomment-5224431022
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is `GStreamer element appsink not found. Please install it.`

`karere` from `26.05` crashes for me with
```
~ » karere

** (process:2): WARNING **: 20:54:42.772: Can't connect to a11y bus: Could not connect: No such file or directory

** (process:2): WARNING **: 20:54:44.278: Can't connect to a11y bus: Could not connect: No such file or directory
GStreamer element appsink not found. Please install it.
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:2): GLib-GObject-CRITICAL **: 20:55:16.786: invalid (NULL) pointer instance

(WebKitWebProcess:2): GLib-GObject-CRITICAL **: 20:55:16.786: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
[2026-08-08T03:55:30Z ERROR karere::window::imp] Web process for account 'default' crashed
```

adding gst plugins to `buildInputs` seems to fix the problem completely. I added the following to `nixpkgs.overlays`:

```
    (final: prev: {
      karere = prev.karere.overrideAttrs (old: {
        buildInputs = (old.buildInputs or []) ++ (with final.gst_all_1; [
          gst-plugins-base
          gst-plugins-good
          gst-plugins-bad
          gst-libav
        ]);
      });
    })
```
