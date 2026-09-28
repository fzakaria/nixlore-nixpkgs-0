From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dankcalendar: init at 1.6.1
Date: Mon, 28 Sep 2026 12:24:29 +0000
Message-ID: <556440.c5869773349@nixpkgs.nixlore.dev>
In-Reply-To: <556440@nixpkgs.nixlore.dev>
References: <556440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556440#issuecomment-5869773349
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes @marcusramberg because that is the preferred way (see dcal repo nix flake code)
> 
> I'm not sure about the "prefer way" since official DankCalendar doc state that there are [two choices of running this at log in: systemd user service or XDG autostart](https://danklinux.com/docs/dankcalendar/installation#running-at-login). I currently use the later one, there is the autostart option in DankCalendar setting which create the autostart entry, and it's work totally fine.
> 
> But sure NixOS module to set up systemd is more elegant in configuration file. Might take a look at that when I have more time.

On NixOS, applications set up with XDG autostart are automatically translated into systemd user services by systemd-xdg-autostart-generator:

```bash
  app-com.danklinux.dankcalendar@autostart.service loaded active running Dank Calendar
  app-org.fcitx.Fcitx5@autostart.service           loaded active running Fcitx 5
  app-polychromatic\x2dautostart@autostart.service loaded active running Polychromatic Autostart

Legend: LOAD   → Reflects whether the unit definition was properly loaded.
        ACTIVE → The high-level unit activation state, i.e. generalization of SUB.
        SUB    → The low-level unit activation state, values depend on unit type.

3 loaded units listed. Pass --all to see loaded but inactive units, too.
To show all installed unit files use 'systemctl list-unit-files'.
```
