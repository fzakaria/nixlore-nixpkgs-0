From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] nixos/polkit: modernize, make pkexec wrapper opt-in
Date: Thu, 11 Jun 2026 04:40:27 +0000
Message-ID: <530106.r4473747049@nixpkgs.nixlore.dev>
In-Reply-To: <530106@nixpkgs.nixlore.dev>
References: <530106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530106#pullrequestreview-4473747049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

GNOME changes look good.

AFAICT from quick [GitHub search](https://github.com/search?q=org%3AGNOME+pkexec+NOT+language%3A%22Gettext+Catalog%22&type=code&p=1):

-  [`gnome-initial-setup`](https://github.com/GNOME/gnome-initial-setup/blob/685ce0533a932aa9f9169bee334a47ea5f07d43a/gnome-initial-setup/pages/software/gis-software-page.c#L99), just like [gnome-software](https://github.com/GNOME/gnome-software/blob/a41df7076f1ea52c63c8a1d83a5146980ed3c2a7/lib/gs-fedora-third-party.c#L300), only needs it on Fedora. (Well gnome-software also uses it for [DKMS](https://github.com/GNOME/gnome-software/blob/a41df7076f1ea52c63c8a1d83a5146980ed3c2a7/lib/gs-dkms-private.c#L179) and [global appstream stuff](https://github.com/GNOME/gnome-software/blob/a41df7076f1ea52c63c8a1d83a5146980ed3c2a7/lib/gs-external-appstream-utils.c#L102), neither of which we support.)
- [mutter](https://github.com/GNOME/mutter/blob/ee9938452f3982bd0b6e64269b80c85c62167fc6/src/backends/meta-backlight-sysfs.c#L113) (the compositor) only requires it for adjusting backlight levels when not using logind so not relevant for us.
- [gnome-remote-desktop](https://github.com/GNOME/gnome-remote-desktop/blob/5230bf33fba09394a201b0acc114715b4da6c054/src/grd-ctl.c#L1118) [has](https://github.com/GNOME/gnome-remote-desktop/blob/5230bf33fba09394a201b0acc114715b4da6c054/src/grd-utils.c#L366) some uses but the interactive commands do not currently work very well anyway.
- gnome-system-monitor might be removed [in a few releases](https://gitlab.gnome.org/GNOME/Incubator/Submission/-/work_items/20)
- [gnome-multi-writer](https://github.com/GNOME/gnome-multi-writer/blob/40854a7d5687a802e0a2708a9cf2f8486534baae/src/gmw-main.c#L801) (not isnstalled by default) uses it for disabled-by-default feature of determining drive sizes but it is currently hardcoded to FHS path so broken.
- gvfs is [open to switching to run0](https://gitlab.gnome.org/GNOME/gvfs/-/work_items/787).

So, hopefully, it will not be needed for GNOME itself much longer.

Unfortunately, the wider ecosystem will probably still rely on it for for a foreseeable future (e.g. GNOME Shell extensions have [a lint pointing people from `pkexec` to `run0`](https://github.com/GNOME/extensions-web/blob/b89b0880931c30b1d22963de23c027a15ada4c5b/shexli/shexli/data/api.toml#L50-L51) so removing it might be quite annoying for users of the long tail.

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
