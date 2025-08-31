From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glabels
Date: Sun, 31 Aug 2025 05:01:23 +0000
Message-ID: <438804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438804
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix run nixpkgs#glabels`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/306145655

### Relevant log output

```console
Error: builder for '/nix/store/lswjn7blb4ai2d9wd4m5z59wirv8xkr4-glabels-3.4.1.drv' failed with exit code 2;
       last 25 log lines:
       >    96 | GType        gtk_action_get_type               (void) G_GNUC_CONST;
       >       |              ^~~~~~~~~~~~~~~~~~~
       > ui-commands.c:1104:9: warning: 'gtk_show_uri' is deprecated: Use 'gtk_show_uri_on_window' instead [-Wdeprecated-declarations]
       >  1104 |         gtk_show_uri (gtk_widget_get_screen (GTK_WIDGET (window)),
       >       |         ^~~~~~~~~~~~
       > In file included from /nix/store/5b4gn3jqabyqwbnz495wd2pqjs6ad7xl-gtk+3-3.24.49-dev/include/gtk-3.0/gtk/gtk.h:200:
       > /nix/store/5b4gn3jqabyqwbnz495wd2pqjs6ad7xl-gtk+3-3.24.49-dev/include/gtk-3.0/gtk/gtkshow.h:33:10: note: declared here
       >    33 | gboolean gtk_show_uri  (GdkScreen   *screen,
       >       |          ^~~~~~~~~~~~
       > ui-commands.c: In function 'gl_ui_cmd_help_about':
       > ui-commands.c:1181:9: warning: 'gtk_action_get_type' is deprecated [-Wdeprecated-declarations]
       >  1181 |         g_return_if_fail (action && GTK_IS_ACTION(action));
       >       |         ^~~~~~~~~~~~~~~~
       > /nix/store/5b4gn3jqabyqwbnz495wd2pqjs6ad7xl-gtk+3-3.24.49-dev/include/gtk-3.0/gtk/deprecated/gtkaction.h:96:14: note: declared here
       >    96 | GType        gtk_action_get_type               (void) G_GNUC_CONST;
       >       |              ^~~~~~~~~~~~~~~~~~~
       > make[4]: *** [Makefile:1112: ui-commands.o] Error 1
       > make[4]: Leaving directory '/build/glabels-3.4.1/src'
       > make[3]: *** [Makefile:1141: all-recursive] Error 1
       > make[3]: Leaving directory '/build/glabels-3.4.1/src'
       > make[2]: *** [Makefile:902: all] Error 2
       > make[2]: Leaving directory '/build/glabels-3.4.1/src'
       > make[1]: *** [Makefile:514: all-recursive] Error 1
       > make[1]: Leaving directory '/build/glabels-3.4.1'
       > make: *** [Makefile:444: all] Error 2
       For full logs, run:
         nix log /nix/store/lswjn7blb4ai2d9wd4m5z59wirv8xkr4-glabels-3.4.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.11 (Xantusia), 25.11.20250728.dc96378`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/fy1zkcaf993w05ylfqx93b27am49i27b-source`



### Notify maintainers


@nico202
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
GitHub: https://github.com/NixOS/nixpkgs/issues/438804
