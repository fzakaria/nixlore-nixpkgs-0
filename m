From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: "Run as a Program" silently fails when using ptyxis as GNOME terminal
Date: Thu, 25 Dec 2025 17:22:59 +0000
Message-ID: <474115.c3691619213@nixpkgs.nixlore.dev>
In-Reply-To: <474115@nixpkgs.nixlore.dev>
References: <474115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474115#issuecomment-3691619213
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the source code:

1. https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/resources/ui/nautilus-files-view-context-menus.ui#L82-83
2. https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/nautilus-files-view.c#L6844
3. https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/nautilus-files-view.c#L6369
4. https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/nautilus-program-choosing.c#L287
5. https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/nautilus-program-choosing.c#L234

This uses standard GLib.

As per https://gitlab.gnome.org/GNOME/glib/-/merge_requests/4503, until intents are ready, you can use `xdg-terminal-exec` to customise the terminal emulator. Something like this should work:

```nix
  xdg.terminal-exec = {
    enable = true;
    settings = {
      default = [ "org.gnome.Ptyxis.desktop" ];
    };
  };
```

Note that this will not have an effect on `Open in Console` or `Open in Terminal` menu items, as those are currently hardcoded in [Nautilus](https://gitlab.gnome.org/GNOME/nautilus/-/blob/e58ddbb4d47251403945aec52b0023489c9a48e2/src/nautilus-files-view.c#L2393-2396) and [GNOME Terminal Nautilus extension](https://github.com/GNOME/gnome-terminal/blob/77ff0237f1b6171f0b00004d9058214197a55803/src/terminal-nautilus.cc#L312-L318), respectively. https://gitlab.gnome.org/GNOME/gnome-control-center/-/issues/3374 tracks that.
