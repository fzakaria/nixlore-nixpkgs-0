From: "Alexuty07" <Alexuty07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uget
Date: Thu, 01 Jan 2026 10:38:15 +0000
Message-ID: <475852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475852
X-GitHub-Login: Alexuty07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix build "github:NixOS/nixpkgs/nixos-unstable#uget"`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/318218784

### Relevant log output

```console
error: Cannot build '/nix/store/299fp63bj28xb8wi7k6lfs147jmny4b8-uget-2.2.3-1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/jp4b9z7qrcn6cbay2bnybpx696zlp3zq-uget-2.2.3-1
       Last 25 log lines:
       >       |      ^~~~~~~~~~~~~~~~~
       > UgtkApp-callback.c:291:9: warning: 'gdk_screen_height' is deprecated [-Wdeprecated-declarations]
       >   291 |         max_y = MAX (0, gdk_screen_height () - menu_requisition.height);
       >       |         ^~~~~
       > /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gdk/gdkmain.h:110:6: note: declared here
       >   110 | gint gdk_screen_height (void) G_GNUC_CONST;
       >       |      ^~~~~~~~~~~~~~~~~
       > UgtkApp-callback.c: In function 'on_window_key_press_event':
       > UgtkApp-callback.c:323:9: warning: 'gtk_menu_popup' is deprecated: Use '(gtk_menu_popup_at_widget, gtk_menu_popup_at_pointer, gtk_menu_popup_at_rect)' instead [-Wdeprecated-declarations]
       >   323 |         gtk_menu_popup (menu, NULL, NULL,
       >       |         ^~~~~~~~~~~~~~
       > /nix/store/fh39ai11kl06jijkj2xjcgka8slkf7q8-gtk+3-3.24.51-dev/include/gtk-3.0/gtk/gtkmenu.h:138:12: note: declared here
       >   138 | void       gtk_menu_popup                 (GtkMenu             *menu,
       >       |            ^~~~~~~~~~~~~~
       > UgtkApp-timeout.c: In function 'ugtk_app_timeout_queuing':
       > UgtkApp-timeout.c:244:57: warning: ignoring return value of 'system' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   244 |                                                         system (app->setting.completion.on_error);
       >       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > UgtkApp-timeout.c:248:57: warning: ignoring return value of 'system' declared with attribute 'warn_unused_result' [-Wunused-result]
       >   248 |                                                         system (app->setting.completion.command);
       >       |                                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[2]: Leaving directory '/build/uget-2.2.3/ui-gtk'
       > make[1]: *** [Makefile:482: all-recursive] Error 1
       > make[1]: Leaving directory '/build/uget-2.2.3'
       > make: *** [Makefile:402: all] Error 2
       For full logs, run:
         nix log /nix/store/299fp63bj28xb8wi7k6lfs147jmny4b8-uget-2.2.3-1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.2, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/7nvf66nqr09mvcvbm3rpgdx4sasqqz3r-nixpkgs/nixpkgs`

### Notify maintainers

@romildo 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475852
