From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prismlauncher: add wrapGAppsHook3
Date: Fri, 24 Apr 2026 21:32:47 +0000
Message-ID: <504578.r4173528192@nixpkgs.nixlore.dev>
In-Reply-To: <504578@nixpkgs.nixlore.dev>
References: <504578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504578#pullrequestreview-4173528192
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would probably be better done by using `wrapGAppsHook3` and editing `postBuild` like so
```diff
@@ -71,6 +75,10 @@ symlinkJoin {
   ++ lib.optional stdenv.hostPlatform.isLinux kdePackages.qtwayland;

   postBuild = ''
+    # Required for org.gtk.Settings.FileChooser
+    gappsWrapperArgsHook
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+
     wrapQtAppsHook
   '';
```
This results in basically the same wrapper without messing around with variables manually
```
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/drb83w6a58kq3i07icqvna1jjzhslqv5-dconf-0.49.0-lib/lib/gio/modules' \
    --prefix 'GIO_EXTRA_MODULES' ':' '/nix/store/drb83w6a58kq3i07icqvna1jjzhslqv5-dconf-0.49.0-lib/lib/gio/modules' \
    --set 'GDK_PIXBUF_MODULE_FILE' '/nix/store/4cvbp49wlc9d7s6rivyz2s4fg8rrz9wd-librsvg-2.61.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/9kng62z4a2afxcs2kpfl8lkb1w0j4wh7-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/8ycx83hg9ba53hmlgq9qcfnm5yikd70j-gtk+3-3.24.52/share/gsettings-schemas/gtk+3-3.24.52' \
    --prefix 'XDG_DATA_DIRS' ':' '/nix/store/7fn4gh1j9zisq5mdiw0qk64yxk09dsxc-prismlauncher-11.0.2/share'
```
It would also help avoid some common mistakes - like GSettings support not being introduced here, which may in turn cause issues with this very dialog

https://github.com/NixOS/nixpkgs/blob/52899bb01321fff317819560b1d7a3bb658cdc75/pkgs/build-support/setup-hooks/wrap-gapps-hook/default.nix#L45-L46

Might also be important to note some possible "bloat" is introduced with this method via librsvg, though
```
<<< master/
>>> with-gapps-hook/

ADDED
[A.] librsvg 2.61.4

SIZE: 3.00 GiB -> 3.02 GiB
DIFF: 15.1 MiB
```
