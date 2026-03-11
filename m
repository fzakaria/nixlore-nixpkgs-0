From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hime
Date: Wed, 11 Mar 2026 13:53:10 +0000
Message-ID: <498878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498878
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Checkout nixpkgs at 90262a3a4bde5120a24b8ddbf88ecf42301e8225
2. Run `nix-build --no-out-link -A hime`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322133200

### Relevant log output

```console
gcc  -Wall -I/nix/store/yiagqd5jpklrr4cgr5rj8wvxsrs67wz5-gtk+-2.24.33-dev/include/gtk-2.0 -I/nix/store/1yyiqpg6nhbfclgi0czkii2mqrczwk6n-gtk+-2.24.33/lib/gtk-2.0/include -I/nix/store/xs67a36cap3rxv5rjx4vcy3mh7h2r5qm-at-spi2-core-2.58.3-dev/include/atk-1.0 -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include -I/nix/store/jhb15l57qmqxck5ddd1dh2ys729vc8gb-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/1qm74vf93ik1xjrr9kl6qvjrklljlcqh-glib-2.86.3/lib/glib-2.0/include -I/nix/store/2pfjag759wflbzpvginva62kkn215c2j-cairo-1.18.4-dev/include/cairo -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include -I/nix/store/n1dpdbrj2s14l02b822jql8kc238zxh7-fontconfig-2.17.1-dev/include -I/nix/store/374f5mfap8y7i6rzc3qnq249ym1nxfdq-freetype-2.13.3-dev/include/freetype2 -I/nix/store/bfbb982lzrfzbvs5v9jwlnz0rbjvl8i9-gdk-pixbuf-2.44.5-dev/include/gdk-pixbuf-2.0 -I/nix/store/99l5iv6m6qzhq6mgfsn3zl74hil4wady-pango-1.57.0-dev/include/pango-1.0 -I/nix/store/x6y6khsf313j6sa6pjcv9ar0k4rkdph1-harfbuzz-12.3.0-dev/include/harfbuzz -DGDK_DISABLE_SINGLE_INCLUDES -DGDK_DISABLE_DEPRECATED -DGTK_DISABLE_SINGLE_INCLUDES -DGTK_DISABLE_DEPRECATED -DG_DISABLE_SINGLE_INCLUDES -DGSEAL_ENABLE -DHIME_BIN_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/bin\" -DHIME_DEFAULT_ICON_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/pixmaps/hime\" -DHIME_OGG_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/hime/ogg\" -DHIME_SCRIPT_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/hime/script\" -DHIME_TABLE_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/hime/table\" -DHIME_VERSION=\"0.9.11\" -DDOC_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/doc/hime\" -DSYS_ICON_DIR=\"/nix/store/jj8x63yh0sri1xdqy7nakc3i78gnw511-hime-0.9.11/share/pixmaps\" -DFREEBSD=0 -I./IMdkit/include -I./im-client -DUSE_XIM=1 -DTRAY_ENABLED=1 -DHIME_I18N_MESSAGE=1 -DUSE_TSIN=1 -c tray-double.c
tray-double.c:65:21: error: conflicting types for 'quit_hime'; have 'void(void)'
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                     ^~~~~~~~~
tray-double.c:61:6: note: previous definition of 'quit_hime' with type 'void(GtkCheckMenuItem *, void *)' {aka 'void(struct _GtkCheckMenuItem *, void *)'}
   61 | void quit_hime (GtkCheckMenuItem *checkmenuitem, gpointer dat) {
      |      ^~~~~~~~~
tray-double.c:65:35: error: conflicting types for 'cb_trad2sim'; have 'void(void)'
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                   ^~~~~~~~~~~
tray-double.c:44:6: note: previous definition of 'cb_trad2sim' with type 'void(GtkCheckMenuItem *, void *)' {aka 'void(struct _GtkCheckMenuItem *, void *)'}
   44 | void cb_trad2sim (GtkCheckMenuItem *checkmenuitem, gpointer dat) {
      |      ^~~~~~~~~~~
tray-double.c:65:51: error: conflicting types for 'cb_sim2trad'; have 'void(void)'
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                                   ^~~~~~~~~~~
tray-double.c:40:6: note: previous definition of 'cb_sim2trad' with type 'void(GtkCheckMenuItem *, void *)' {aka 'void(struct _GtkCheckMenuItem *, void *)'}
   40 | void cb_sim2trad (GtkCheckMenuItem *checkmenuitem, gpointer dat) {
      |      ^~~~~~~~~~~
tray-double.c:104:35: error: initialization of 'void (*)(GtkCheckMenuItem *, void *)' {aka 'void (*)(struct _GtkCheckMenuItem *, void *)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  104 |     {N_ ("Exit"), GTK_STOCK_QUIT, quit_hime},
      |                                   ^~~~~~~~~
tray-double.c:104:35: note: (near initialization for 'mitems_main[2].cb')
tray-double.c:65:21: note: 'quit_hime' declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                     ^~~~~~~~~
tray-double.c:130:51: error: initialization of 'void (*)(GtkCheckMenuItem *, void *)' {aka 'void (*)(struct _GtkCheckMenuItem *, void *)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  130 |     {N_ ("Trad. to Simp. conversion tool"), NULL, cb_trad2sim},
      |                                                   ^~~~~~~~~~~
tray-double.c:130:51: note: (near initialization for 'mitems_state[1].cb')
tray-double.c:65:35: note: 'cb_trad2sim' declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                   ^~~~~~~~~~~
tray-double.c:131:51: error: initialization of 'void (*)(GtkCheckMenuItem *, void *)' {aka 'void (*)(struct _GtkCheckMenuItem *, void *)'} from incompatible pointer type 'void (*)(void)' [-Wincompatible-pointer-types]
  131 |     {N_ ("Simp. to Trad. conversion tool"), NULL, cb_sim2trad},
      |                                                   ^~~~~~~~~~~
tray-double.c:131:51: note: (near initialization for 'mitems_state[2].cb')
tray-double.c:65:51: note: 'cb_sim2trad' declared here
   65 | void kbm_toggle (), quit_hime (), cb_trad2sim (), cb_sim2trad ();
      |                                                   ^~~~~~~~~~~
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05pre956934.cf59864ef8aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version:
```
nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuki/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuki/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/yuki/.nix-profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/yuki/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuki/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/4n2gh29y4xarl0hipc71j7m8w7hdf74q-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/42kiqk538fx15zbdh6g8g5r0xcxqnz9c-lix-2.94.0/share
```
 - nixpkgs: `/etc/nix-path/nixpkgs` (links to `/nix/store/i2k3k2y8k45xzcigv3dyhbdgzwf4l0br-source`)


### Notify maintainers

@yanganto

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/498878
