From: "FedeCuci" <FedeCuci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zapzap: crashes when opening the file picker (org.gtk.Settings.FileChooser schema not installed)
Date: Mon, 23 Nov 2026 10:08:45 +0000
Message-ID: <592053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592053
X-GitHub-Login: FedeCuci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05.20261121)

### Describe the bug

ZapZap 6.5.2.1 aborts as soon as a file dialog opens (e.g. attaching a file in a chat) on GNOME/Wayland:

```
Settings schema 'org.gtk.Settings.FileChooser' is not installed
Received signal 6
...
g_settings_set_property
...
_gtk_file_chooser_get_settings_for_widget (libgtk-3.so.0)
```

Qt picks the GTK3 platform theme dialog, but the wrapper doesn't put GTK3's GSettings schemas on `XDG_DATA_DIRS`, and a GNOME session on NixOS doesn't provide them (only the gtk4 schemas are there).

### Steps to reproduce

1. Run `zapzap` in a GNOME Wayland session and log in.
2. Click the attach button and choose a document/photo.
3. The app aborts.

### Workaround / possible fix

Adding the schemas to the wrapper fixes it:

```nix
(zapzap.overrideAttrs (old: {
  preFixup = (old.preFixup or "") + ''
    makeWrapperArgs+=(--prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}")
  '';
}))
```

In the package itself, adding `wrapGAppsHook3` (with `dontWrapGApps = true` and `makeWrapperArgs+=("''${gappsWrapperArgs[@]}")` in `preFixup`) is probably the cleaner fix.

### System metadata

- system: `"x86_64-linux"`
- host os: NixOS 26.05, GNOME 50 (Wayland)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592053
