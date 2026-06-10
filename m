From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] preflight: init at 1.2.0
Date: Wed, 10 Jun 2026 09:26:44 +0000
Message-ID: <522441.c4668602871@nixpkgs.nixlore.dev>
In-Reply-To: <522441@nixpkgs.nixlore.dev>
References: <522441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522441#issuecomment-4668602871
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure the issue has something to do with wrapGappsHook3 not applying to the `preflight` binary?

For example when inspecting the [sfwbar]() binary I get
```
$ nix build .#sfwbar && cat result/bin/sfwbar | grep --text makeCWrapper
makeCWrapper '/nix/store/q4dw9izqnlllwkrmf0ri3smpdyaz71s3-sfwbar-1.0_beta17/bin/.sfwbar-wrapped' \
# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
```
And indeed if you just inspect the `cat` output manually you will see the GTK stuff being set that presumably fixes the issue
```
# ------------------------------------------------------------------------------------
# The C-code for this binary wrapper has been generated using the following command:


makeCWrapper '/nix/store/q4dw9izqnlllwkrmf0ri3smpdyaz71s3-sfwbar-1.0_beta17/bin/.sfwbar-wrapped' \
    --inherit-argv0 \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/i8dcswdbyy337aw266f922lbik0jy8g6-dconf-0.49.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/i8dcswdbyy337aw266f922lbik0jy8g6-dconf-0.49.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/91lgsf2dixa2mni74pvy3k6rxp2m32dr-librsvg-2.62.1/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/k8a44404day9i86sxkjm0gq5ymlvyh06-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/v7fvwaf6j1hwvb9dmwfa97nzmrlshqai-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52:/nix/store/m2kqwy3rb25dy5zi5sjl4f6raryb67y9-pipewire-1.6.5/share/gsettings-schemas/pipewire-1.6.5' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/q4dw9izqnlllwkrmf0ri3smpdyaz71s3-sfwbar-1.0_beta17/share'


# (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
# ------------------------------------------------------------------------------------
```

But this note is not present in the `preflight` binary
```
$ nix build .#preflight && cat result/bin/preflight | grep --text makeCWrapper

```

Edit: In the [build logs](https://hydra.nixos.org/build/328957352/nixlog/1) for sfwbar, there is a line specifically calling out the binary being wrapped as part of fixupPhase:
```
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Wrapping program '/nix/store/q4dw9izqnlllwkrmf0ri3smpdyaz71s3-sfwbar-1.0_beta17/bin/sfwbar'
```

This is missing  from the preflight logs
```
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
separating debug info from /nix/store/kiq824bs1q8l946w4zfi041g779svldl-preflight-1.1.0/bin/preflight (build ID 026f96c2ac1df8f01821d
3460e15de34f25ac11c)
separate-debug-info: copying patched source files to /nix/store/3jhhsqljv3gfnsf1xskxslzf9ls2ccjn-preflight-1.1.0-debug/src/overlay..
.
/build /build/source/build
...
```
It seems to work fine on [prusa-slicer](https://hydra.nixos.org/build/331042309/nixlog/1) for some reason, which this derivation is based on
```
Running phase: gappsWrapperArgsHook
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: dropIconThemeCache
Running phase: fixupPhase
Symlinking parent icon themes...
Wrapping program '/nix/store/3z6zk3scc5nxac7hn3v50iawcia5ilfs-prusa-slicer-2.9.5/bin/prusa-slicer'
Not wrapping link: '/nix/store/3z6zk3scc5nxac7hn3v50iawcia5ilfs-prusa-slicer-2.9.5/bin/prusa-gcodeviewer' (already wrapped)
```
