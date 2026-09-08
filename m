From: "OptimoSupreme" <OptimoSupreme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-control-center: "Fingerprint Login" row never shown because GDM's org.gnome.login-screen schema is not on the session XDG_DATA_DIRS
Date: Tue, 08 Sep 2026 13:37:37 +0000
Message-ID: <561267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/561267
X-GitHub-Login: OptimoSupreme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

GNOME Settings (gnome-control-center) never shows the "Fingerprint Login" row in System → Users on NixOS, even when `services.fprintd.enable = true`, GDM is the display manager, and fprintd sees a supported reader.

The Users panel only shows the row if it can load GDM's `org.gnome.login-screen` GSettings schema (`panels/system/users/cc-user-page.c`, `update_fingerprint_row_state`: `visible = … && (self->login_screen_settings && g_settings_get_boolean (…, "enable-fingerprint-authentication"))`, where `login_screen_settings = settings_or_null ("org.gnome.login-screen")`). That schema ships in the `gdm` package (`share/gsettings-schemas/gdm-<ver>/glib-2.0/schemas/org.gnome.login-screen.gschema.xml`), but nothing puts that directory on the GNOME session's `XDG_DATA_DIRS`:

- `nixos/modules/services/desktop-managers/gnome.nix` exports the `gsettings-schemas` dirs of `services.desktopManager.gnome.sessionPath` only (gsettings-desktop-schemas, gnome-settings-daemon, gnome-session, gnome-shell).
- `pkgs/by-name/gn/gnome-control-center/package.nix` doesn't reference `gdm` at all, so the wrapper doesn't carry it either.

So `settings_or_null` returns NULL and the row is hidden before fprintd is ever consulted. The panel's condition has been the same since gnome-control-center 46, and neither file mentions `gdm` on nixos-24.05 through master, so this presumably affects every release since 24.05 (verified on 26.05 only).

### Steps To Reproduce

1. GNOME with GDM, `services.fprintd.enable = true`, a reader libfprint supports (here: Elan MOC, USB 04f3:0c82; `fprintd-list $USER` from a graphical terminal reports the device).
2. Open Settings → System → Users: no "Fingerprint Login" row.
3. In the same session: `gsettings get org.gnome.login-screen enable-fingerprint-authentication` → `No such schema “org.gnome.login-screen”`.
4. `XDG_DATA_DIRS=/run/current-system/sw/share/gsettings-schemas/gdm-50.2:$XDG_DATA_DIRS gnome-control-center users` → the row appears (state "Disabled", enrolment works).

`G_MESSAGES_DEBUG=all gnome-control-center -v users` shows the fprintd side is fine ("Fprintd replied with 1 device(s)", "Device Elan MOC Sensors has 0 enrolled fingers", "state changed to 3") — the row is hidden by the schema check alone.

### Expected behavior

The row is shown when GDM is enabled, as on FHS distributions where gdm's schema lands in `/usr/share/glib-2.0/schemas`.

### Possible fix

Either expose the schema from the GDM module when it is enabled, e.g. in `gdm.nix`:
```nix
environment.extraInit = ''
  export XDG_DATA_DIRS=$XDG_DATA_DIRS''${XDG_DATA_DIRS:+:}${pkgs.gdm}/share/gsettings-schemas/${pkgs.gdm.name}
'';
```
(or add `pkgs.gdm` to `services.desktopManager.gnome.sessionPath`, which also adds its typelib and `lib` to the session), or have the gnome-control-center wrapper carry it (`--prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath gdm}"` in `preFixup`). The module-side fix matches the panel's intent (the row is only meaningful when GDM handles login). The `extraInit` line above, in a user config, is a working workaround.

### Metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.2.3, NixOS, 26.05 (Yarara), 26.05.20260905.6713828`
- gnome-control-center 50.4, gdm 50.2, fprintd/libfprint 1.94.10
- nixpkgs: `github:NixOS/nixpkgs/nixos-26.05` rev 6713828 (same code on nixos-unstable)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/561267
