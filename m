From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: fix cmake include path
Date: Sat, 19 Jul 2025 14:29:46 +0000
Message-ID: <426650.c3092380621@nixpkgs.nixlore.dev>
In-Reply-To: <426650@nixpkgs.nixlore.dev>
References: <426650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426650#issuecomment-3092380621
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This should also fix #425306.

While it does allow `configurePhase` to run successfully, the undefined callback errors remain for darktable:

```
In file included from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gobject/gobject.h:30,
                 from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gobject/gbinding.h:31,
                 from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/gioenums.h:30,
                 from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/giotypes.h:30,
                 from /nix/store/g9py24z458m8pxfhdzcyx15yyj26idfa-glib-2.84.3-dev/include/glib-2.0/gio/gio.h:28,
                 from /nix/store/l0qkjddy24jalygaj1yxd33gk6vn0yyp-gtk+3-3.24.49-dev/include/gtk-3.0/gdk/gdkapplaunchcontext.h:28,
                 from /nix/store/l0qkjddy24jalygaj1yxd33gk6vn0yyp-gtk+3-3.24.49-dev/include/gtk-3.0/gdk/gdk.h:32,
                 from /nix/store/l0qkjddy24jalygaj1yxd33gk6vn0yyp-gtk+3-3.24.49-dev/include/gtk-3.0/gtk/gtk.h:30,
                 from /build/darktable-5.2.0/src/common/utility.h:21,
                 from /build/darktable-5.2.0/src/common/darktable.h:46,
                 from /build/darktable-5.2.0/src/common/colorlabels.h:21,
                 from /build/darktable-5.2.0/src/bauhaus/bauhaus.h:23,
                 from /build/darktable-5.2.0/src/gui/preferences.c:22:
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h: In function 'init_tab_generated':
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h:4365:62: error: 'preferences_changed_callback_id325' undeclared (first use in this function); did you mean 'preferences_changed_callback_id324'?
 4365 |     g_signal_connect(G_OBJECT(widget), "changed", G_CALLBACK(preferences_changed_callback_id325), labdef);
      |                                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h:4365:62: note: each undeclared identifier is reported only once for each function it appears in
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h:4366:63: error: 'preferences_response_callback_id326' undeclared (first use in this function); did you mean 'preferences_response_callback_id126'?
 4366 |     g_signal_connect(G_OBJECT(dialog), "response", G_CALLBACK(preferences_response_callback_id326), widget);
      |                                                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h:4376:74: error: 'reset_widget_id327' undeclared (first use in this function); did you mean 'reset_widget_id37'?
 4376 |     g_signal_connect(G_OBJECT(labelev), "button-press-event", G_CALLBACK(reset_widget_id327), (gpointer)widget);
      |                                                                          ^~~~~~~~~~~~~~~~~~
/build/darktable-5.2.0/build/nix/store/adp62hfvsi1cxb8lwfynzc81ka3wv2bl-darktable-5.2.0/bin/preferences_gen.h:4404:62: error: 'preferences_changed_callback_id328' undeclared (first use in this function); did you mean 'preferences_changed_callback_id324'?
 4404 |     g_signal_connect(G_OBJECT(widget), "changed", G_CALLBACK(preferences_changed_callback_id328), labdef);
      |                                                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
