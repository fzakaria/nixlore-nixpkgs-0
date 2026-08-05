From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnome-settings-daemon: cleanup dependencies
Date: Wed, 05 Aug 2026 20:39:55 +0000
Message-ID: <549502.c5197084798@nixpkgs.nixlore.dev>
In-Reply-To: <549502@nixpkgs.nixlore.dev>
References: <549502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549502#issuecomment-5197084798
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, thanks for checking, I ran a full diff but completely failed notice that this particular line just wasn't patched at all anymore now.

I agree, it's probably wise to test this in a running system. 

Here's the diff of the `strings` output on `gsd-a11y-settings`:

```diff
--- /tmp/zsh5c0QVM      2026-08-05 22:32:13.744203645 +0200
+++ /tmp/zshfhYHHV      2026-08-05 22:32:13.746203551 +0200
@@ -8,7 +8,6 @@
 __libc_start_main
 execv
 __cxa_finalize
-putenv
 getenv
 __asprintf_chk
 abort
@@ -39,22 +38,18 @@
 /nix/store/g0pqx1ij6s5w5s1k3jp6i5hcbm1ijpmz-dconf-0.49.0-lib/lib/gio/modules
 GIO_EXTRA_MODULES
 /nix/store/7zs15izisvb0743s3zc91w1nifmdx2w6-glib-networking-2.80.1/lib/gio/modules
-GDK_PIXBUF_MODULE_FILE=/nix/store/jd1pyiasqak959zqzq3xlrbz392rav5c-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
-/nix/store/cz4h4gy3by68c682ysrwl2ripcpwa3xd-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/nz5pnnpk9ch027cl1z7b56l97dymcg18-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52:/nix/store/93z5lqqrn6d1jnq1x5vyiyr9hrgg7g8n-libgnomekbd-3.28.1/share/gsettings-schemas/libgnomekbd-3.28.1:/nix/store/sbmsqn5027phqpp9n33b52jw0f99gqa4-colord-1.4.8/share/gsettings-schemas/colord-1.4.8:/nix/store/r55hilsks65k9dcx10sx6mbzv3jf0mvz-libgweather-4.6.0/share/gsettings-schemas/libgweather-4.6.0:/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/share/gsettings-schemas/gnome-settings-daemon-50.1
+/nix/store/sbmsqn5027phqpp9n33b52jw0f99gqa4-colord-1.4.8/share/gsettings-schemas/colord-1.4.8:/nix/store/cz4h4gy3by68c682ysrwl2ripcpwa3xd-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/r55hilsks65k9dcx10sx6mbzv3jf0mvz-libgweather-4.6.0/share/gsettings-schemas/libgweather-4.6.0:/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/share/gsettings-schemas/gnome-settings-daemon-50.1
 XDG_DATA_DIRS
-/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/share
-/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/libexec/.gsd-a11y-settings-wrapped
+/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/share
+/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/libexec/.gsd-a11y-settings-wrapped
 # ------------------------------------------------------------------------------------
 # The C-code for this binary wrapper has been generated using the following command:
-makeCWrapper '/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/libexec/.gsd-a11y-settings-wrapped' \
+makeCWrapper '/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/libexec/.gsd-a11y-settings-wrapped' \
     --inherit-argv0 \
     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g0pqx1ij6s5w5s1k3jp6i5hcbm1ijpmz-dconf-0.49.0-lib/lib/gio/modules' \
     --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/7zs15izisvb0743s3zc91w1nifmdx2w6-glib-networking-2.80.1/lib/gio/modules' \
-    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/g0pqx1ij6s5w5s1k3jp6i5hcbm1ijpmz-dconf-0.49.0-lib/lib/gio/modules' \
-    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/7zs15izisvb0743s3zc91w1nifmdx2w6-glib-networking-2.80.1/lib/gio/modules' \
-    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/jd1pyiasqak959zqzq3xlrbz392rav5c-gdk-pixbuf-2.44.6/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
-    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/cz4h4gy3by68c682ysrwl2ripcpwa3xd-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/nz5pnnpk9ch027cl1z7b56l97dymcg18-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52:/nix/store/93z5lqqrn6d1jnq1x5vyiyr9hrgg7g8n-libgnomekbd-3.28.1/share/gsettings-schemas/libgnomekbd-3.28.1:/nix/store/sbmsqn5027phqpp9n33b52jw0f99gqa4-colord-1.4.8/share/gsettings-schemas/colord-1.4.8:/nix/store/r55hilsks65k9dcx10sx6mbzv3jf0mvz-libgweather-4.6.0/share/gsettings-schemas/libgweather-4.6.0:/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/share/gsettings-schemas/gnome-settings-daemon-50.1' \
-    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/kk6d5smf1x0nhyvw463g8x92w41rg56a-gnome-settings-daemon-50.1/share'
+    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/sbmsqn5027phqpp9n33b52jw0f99gqa4-colord-1.4.8/share/gsettings-schemas/colord-1.4.8:/nix/store/cz4h4gy3by68c682ysrwl2ripcpwa3xd-gsettings-desktop-schemas-50.1/share/gsettings-schemas/gsettings-desktop-schemas-50.1:/nix/store/r55hilsks65k9dcx10sx6mbzv3jf0mvz-libgweather-4.6.0/share/gsettings-schemas/libgweather-4.6.0:/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/share/gsettings-schemas/gnome-settings-daemon-50.1' \
+    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/jij9p9afc2ci8s8zh9h0m723mcfh93k5-gnome-settings-daemon-50.1/share'
 # (Use `nix-shell -p makeBinaryWrapper` to get access to makeCWrapper in your shell)
 # ------------------------------------------------------------------------------------
 ;*3$"
@@ -84,7 +79,6 @@
 __stack_chk_fail@GLIBC_2.4
 DOCSTRING
 __asprintf_chk@GLIBC_2.8
-putenv@GLIBC_2.2.5
 __data_start
 __gmon_start__
 __dso_handle
```

- `GDK_PIXBUF_MODULE_FILE` is gone
- `GIO_EXTRA_MODULES` lost two entries (`dconf`, `glib-networking`)
- `XDG_DATA_DIRS` lost two entries as well (`gtk+3`, `libgnomekbd`)

`XDG_DATA_DIRS` I'm pretty sure is correct, `GIO_EXTRA_MODULES` not so much, but hard to say... `GDK_PIXBUF_MODULE_FILE` is probably gone due to `gtk+3` gone.
