From: "Daniil-Makarov" <Daniil-Makarov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regreet: static background images still go through GStreamer video decoding (glycin loaders missing from the wrapper)
Date: Thu, 27 Aug 2026 10:19:08 +0000
Message-ID: <557002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557002
X-GitHub-Login: Daniil-Makarov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`regreet` 0.5.0 loads background images through [glycin](https://gitlab.gnome.org/GNOME/glycin), which delegates decoding to separate loader processes shipped by the `glycin-loaders` package and launched sandboxed via `bwrap`.

The `regreet` package provides neither: `glycin-loaders` is not in `XDG_DATA_DIRS` and `bubblewrap` is not in `PATH`. So `load_image()` can never succeed, and ReGreet silently takes its fallback path — `gtk::MediaFile` with `set_loop(true)` — i.e. it decodes the still JPEG/PNG as a **looping video** through GStreamer.

Consequences on an otherwise idle login screen:

* over one core of CPU burned continuously, ~400 MB RSS;
* `Gtk-CRITICAL **: gtk_gst_media_file_source_setup_cb: assertion 'stream != NULL' failed`;
* after 10–15 seconds `Gdk-Message: Error 22 (Invalid argument) dispatching to Wayland display`, GDK terminates the process, greetd logs `check_children: greeter exited without creating a session` and restarts the greeter — the screen blanks and the login screen reappears, losing whatever was typed.

This is a silent regression of an upstream fix: the ReGreet 0.5.0 release notes list *“Fix high resource usage of GStreamer on static images by using glycin instead”*. Without the loaders, packaging puts that GStreamer path back.

Measured A/B in a nested headless sway with a deliberately bare environment (`env -i`, as in a greetd session), same config and same wallpaper, measured over 20 s of idle after a 10 s warm-up:

| regreet package | CPU per 20 s idle | peak RSS |
| --- | --- | --- |
| as packaged | **27 s** | 424 MB |
| + glycin loaders and bubblewrap in the wrapper | **0 s** | 411 MB |

Note that the failure only shows up in a real greeter session. When regreet is started from a normal desktop session it usually works, because glycin then finds loaders through the inherited `XDG_DATA_DIRS` — which is why this is easy to miss.

### Related history

* #532825 — *regreet: crashes on launch when using a background image*, closed as fixed by #530302. That was the same GStreamer fallback path, in the 0.4.x era.
* With 0.5.0 upstream moved static image decoding to glycin, so the GStreamer path should no longer be reached at all. Because the loaders are missing from the wrapper, it is reached again — this time as a slow burn (idle CPU spin, then the greeter dies after ~15 s) rather than an immediate crash on launch.

### Steps To Reproduce

1. Enable the greeter with a background image:
   ```nix
   services.displayManager.regreet = {
     enable = true;
     settings.background = {
       path = "/path/to/wallpaper.jpg";
       fit = "Cover";
     };
   };
   ```
2. Log out and stay on the login screen for ~15 s.
3. The screen blanks and the login screen restarts. `journalctl -u greetd` shows `check_children: greeter exited without creating a session`; regreet's stderr (which greetd normally discards — capture it explicitly) shows the GStreamer assertion and the Wayland `Error 22`.

Alternatively, without a greeter: `env -i WAYLAND_DISPLAY=… XDG_RUNTIME_DIR=… regreet --demo --config …` with a `[background]` section, and watch CPU.

### Expected behaviour

The background image is decoded once into a texture by glycin, and the greeter stays idle.

### Proposed fix

```nix
  preFixup = ''
    gappsWrapperArgs+=(
      --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
      --prefix PATH : "${bubblewrap}/bin"
    )
  '';
```

Version compatibility: the `glycin` crate 3.0.8 used by regreet 0.5.0 has `COMPAT_VERSION = 2` and therefore looks for `share/glycin-loaders/2+/conf.d`, which `glycin-loaders` 2.1.5 provides. `bwrap` is invoked by name (`Command::new("bwrap")`), so it has to be in `PATH`.

I am happy to open a PR with this if the approach looks right.

### Notify maintainers

@fufexan

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260819.ffb3c9b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs revision: `c0b0e0fddf73fd517c3471e546c0df87a42d53f4`
 - regreet: 0.5.0, glycin-loaders: 2.1.5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/557002
