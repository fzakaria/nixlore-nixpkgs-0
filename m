From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-calendar: Crash assertion 'tz != NULL' failed. System does not seem to provide a timezone to GLib
Date: Fri, 26 Dec 2025 23:01:30 +0000
Message-ID: <474452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474452
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I suspect it's the same problem as in: https://gitlab.gnome.org/GNOME/gnome-calendar/-/issues/1048

A PR seems to have been submitted to fix the problem in flatpak, but not nixpkgs. I have gnome-calendar through the gnome nixOS system module, but I'm experiencing the same problem in the nixpkgs version and there doesn't seem to be an issue for it yet


### Steps to reproduce

1. `nix-shell -p gnome-calendar --run gnome-calendar`

### Expected behaviour

gnome-calendar launches

### Screenshots

_No response_

### Relevant log output

The error generated:
```
> gnome-calendar

(process:9899): GLib-CRITICAL **: 20:06:27.955: g_time_zone_get_identifier: assertion 'tz != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.115: g_date_time_new_now: assertion 'tz != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_get_day_of_month: assertion 'datetime != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_get_month: assertion 'datetime != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_get_year: assertion 'datetime != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_get_timezone: assertion 'datetime != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_new: assertion 'tz != NULL' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_format: assertion 'datetime != NULL' failed

** (gnome-calendar:9899): CRITICAL **: 20:06:28.271: gcal_range_contains_datetime: assertion 'datetime' failed

(gnome-calendar:9899): GLib-CRITICAL **: 20:06:28.271: g_date_time_add_weeks: assertion 'datetime != NULL' failed
**
ERROR:../src/utils/gcal-date-time-utils.c:84:gcal_date_time_get_start_of_week: assertion failed: (date != NULL)
Bail out! ERROR:../src/utils/gcal-date-time-utils.c:84:gcal_date_time_get_start_of_week: assertion failed: (date != NULL)
[1]    9899 abort (core dumped)  gnome-calendar
```

### Additional context

_No response_

### System metadata

```
> nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.62, NixOS, 25.11 (Xantusia), 25.11.20251215.c6f52eb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - nixpkgs: `/nix/store/h804a5w2y4cqmzkrcgp37m8804ialqi4-source`

```

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/474452
