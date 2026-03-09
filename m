From: "maarekj" <maarekj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa: missing gsettings schema wrapping
Date: Mon, 09 Mar 2026 08:52:33 +0000
Message-ID: <494628.c4022143403@nixpkgs.nixlore.dev>
In-Reply-To: <494628@nixpkgs.nixlore.dev>
References: <494628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/494628#issuecomment-4022143403
X-GitHub-Login: maarekj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encountered the same issue with FirefoxPWA (WhatsApp PWA) crashing when opening the file chooser on GNOME + Wayland.

The coredump stack trace confirmed the crash path: `nsFilePicker::OpenNonPortal` → `_gtk_file_chooser_get_settings_for_widget` → `g_settings_set_property` → fatal `g_log` (SIGTRAP) because the `org.gtk.Settings.FileChooser` GSettings schema (from GTK3) was missing from `XDG_DATA_DIRS`.

**Workaround**: Add the GTK3 GSettings schemas path to `XDG_DATA_DIRS` in your NixOS configuration:

```nix
# e.g. in a desktop.nix module
{ pkgs, ... }:
{
  environment.sessionVariables = {
    XDG_DATA_DIRS = [
      "${pkgs.gtk3}/share/gsettings-schemas/${pkgs.gtk3.name}"
    ];
  };
}
```

This gets merged with the existing `XDG_DATA_DIRS` set by the GNOME module. After a rebuild + session re-login (or `source /etc/set-environment`), the file chooser works.

I agree with @yuyuyureka that the proper fix would be to improve the `firefoxpwa` package wrapping to include the GTK3 GSettings schemas, similar to what `wrapFirefox` does for the regular Firefox package.
