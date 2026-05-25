From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-calendar: Crash assertion 'tz != NULL' failed. System does not seem to provide a timezone to GLib
Date: Mon, 25 May 2026 23:27:03 +0000
Message-ID: <474452.c4537986670@nixpkgs.nixlore.dev>
In-Reply-To: <474452@nixpkgs.nixlore.dev>
References: <474452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474452#issuecomment-4537986670
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same here. Trace of the problem:

```
~ ❯ gnome-calendar                 

(process:3450): GLib-CRITICAL **: 17:21:40.688: g_time_zone_get_identifier: assertion 'tz != NULL' failed

(gnome-calendar:3450): Adwaita-WARNING **: 17:21:40.865: The resource style-dark.css is deprecated and shouldn't be used anymore. Use style.css with media queries instead.

(gnome-calendar:3450): Adwaita-WARNING **: 17:21:40.865: The resource style-hc.css is deprecated and shouldn't be used anymore. Use style.css with media queries instead.

(gnome-calendar:3450): Adwaita-WARNING **: 17:21:40.865: The resource style-hc-dark.css is deprecated and shouldn't be used anymore. Use style.css with media queries instead.

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.240: g_date_time_new_now: assertion 'tz != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_get_day_of_month: assertion 'datetime != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_get_month: assertion 'datetime != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_get_year: assertion 'datetime != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_get_timezone: assertion 'datetime != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_new: assertion 'tz != NULL' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_format: assertion 'datetime != NULL' failed

** (gnome-calendar:3450): CRITICAL **: 17:21:41.433: gcal_range_contains_datetime: assertion 'datetime' failed

(gnome-calendar:3450): GLib-CRITICAL **: 17:21:41.433: g_date_time_add_weeks: assertion 'datetime != NULL' failed
**
ERROR:../src/utils/gcal-date-time-utils.c:84:gcal_date_time_get_start_of_week: assertion failed: (date != NULL)
Bail out! ERROR:../src/utils/gcal-date-time-utils.c:84:gcal_date_time_get_start_of_week: assertion failed: (date != NULL)
zsh: IOT instruction (core dumped)  gnome-calendar
```

System info:

```
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.20260523.64c08a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/81sr43harc753claf8bzyv3mrnjzq652-source`
```

Gnome Calendar works if I launch it with `TZDIR=/etc/zoneinfo gnome-calendar`
