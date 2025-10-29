From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadlock-mod-manager: init at 0.10.1
Date: Wed, 29 Oct 2025 13:04:50 +0000
Message-ID: <456702.rc2472943811@nixpkgs.nixlore.dev>
In-Reply-To: <456702.rc2472833614@nixpkgs.nixlore.dev>
References: <456702@nixpkgs.nixlore.dev> <456702.rc2472833614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456702#discussion_r2472943811
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadlock-modmanager/package.nix b/pkgs/by-name/de/deadlock-modmanager/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +            gstreamer
> +            gst-plugins-base
> +            gst-plugins-good
> +            gst-plugins-bad
> +          ]
> +        )
> +      }"
> +      --prefix GIO_EXTRA_MODULES : "${glib-networking}/lib/gio/modules"

This one can be removed, it's already handled by the hook (see the `GIO_EXTRA_MODULES` in there twice).

```
# The C-code for this binary wrapper has been generated using the following command:
makeCWrapper '/nix/store/bv9r8f19mq46hbf8ar1dy1mk91jbk52z-deadlock-modmanager-0.9.2/bin/.deadlock-modmanager-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g3rba3ad94lxlrz8i1ihrz93fx8fn5i8-dconf-0.40.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/anj6mppaq5shhny35x0f0irakai6rkqr-glib-networking-2.80.1/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/xxj0950kyqj5l82prbmrnqq46wq75aq7-librsvg-2.61.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/03iq7iqv9avzxhxpf791n0asqg11rj3a-gsettings-desktop-schemas-48.0/share/gsettings-schemas/gsettings-desktop-schemas-48.0:/nix/store/7a7q00p33dfr35x3j9hqkklmlvnhv5rn-gtk+3-3.24.49/share/gsettings-schemas/gtk+3-3.24.49' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/bv9r8f19mq46hbf8ar1dy1mk91jbk52z-deadlock-modmanager-0.9.2/share' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/bgl9v7hvhdg2d2r8kn708hnavzhh3qwl-gstreamer-1.26.5/lib/gstreamer-1.0:/nix/store/ikgd92pswpv7hxhwid6dav73ldycr4lk-gst-plugins-base-1.26.5/lib/gstreamer-1.0:/nix/store/9yi2hy1a04yp1v5m4m165hq2g082xcz7-gst-plugins-good-1.26.5/lib/gstreamer-1.0:/nix/store/qfjd8x4psxhw64c3vxjd52fcagh6b99d-gst-plugins-bad-1.26.5/lib/gstreamer-1.0' \
    --set 'FONTCONFIG_FILE' '/nix/store/ymdmkdnl1swmlyd9b9kii5khpys633f1-fontconfig-2.17.1/etc/fonts/fonts.conf' \
    --set 'TAURI_DIST_DIR' '/nix/store/bv9r8f19mq46hbf8ar1dy1mk91jbk52z-deadlock-modmanager-0.9.2/share/deadlock-modmanager/dist' \
    --set 'WEBKIT_DISABLE_COMPOSITING_MODE' '1' \
    --set 'WEBKIT_DISABLE_DMABUF_RENDERER' '1' \
    --set 'GDK_BACKEND' 'x11' \
    --prefix 'PATH' ':' '/nix/store/sr7la46h19znfxdm7py95jh6cmdr4gwc-desktop-file-utils-0.28/bin' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/bgl9v7hvhdg2d2r8kn708hnavzhh3qwl-gstreamer-1.26.5/lib/gstreamer-1.0:/nix/store/ikgd92pswpv7hxhwid6dav73ldycr4lk-gst-plugins-base-1.26.5/lib/gstreamer-1.0:/nix/store/9yi2hy1a04yp1v5m4m165hq2g082xcz7-gst-plugins-good-1.26.5/lib/gstreamer-1.0:/nix/store/qfjd8x4psxhw64c3vxjd52fcagh6b99d-gst-plugins-bad-1.26.5/lib/gstreamer-1.0' \
    --prefix 'GST_PLUGIN_SYSTEM_PATH_1_0' ':' '/nix/store/xgxiw3kxbfgm616i7b7zq0a8820d9nix-gstreamer-1.26.5-bin/lib/gstreamer-1.0:/nix/store/ikgd92pswpv7hxhwid6dav73ldycr4lk-gst-plugins-base-1.26.5/lib/gstreamer-1.0:/nix/store/9yi2hy1a04yp1v5m4m165hq2g082xcz7-gst-plugins-good-1.26.5/lib/gstreamer-1.0:/nix/store/qfjd8x4psxhw64c3vxjd52fcagh6b99d-gst-plugins-bad-1.26.5/lib/gstreamer-1.0' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/anj6mppaq5shhny35x0f0irakai6rkqr-glib-networking-2.80.1/lib/gio/modules'
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
```
