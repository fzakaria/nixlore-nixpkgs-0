From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pwvucontrol: gtk4 theming possibly broken along with LEDs
Date: Sat, 24 Jan 2026 18:55:47 +0000
Message-ID: <479501.c3795350072@nixpkgs.nixlore.dev>
In-Reply-To: <479501@nixpkgs.nixlore.dev>
References: <479501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479501#issuecomment-3795350072
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly enough, all my GTK3 apps work just fine.  Gimp, inkscape, piper, all are dark themed by default.

I started up pwvucontrol from the command line with ```strace -ff -s 8192 pwvucontrol``` just to see what it was looking for on the file system.  It turned up some interesting stuff:

```
[pid 28489] openat(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/settings.ini", O_RDONLY|O_CLOEXEC) = 17
[pid 28489] fstat(17, {st_mode=S_IFREG|0444, st_size=132, ...}) = 0
[pid 28489] read(17, "[Settings]\ngtk-application-prefer-dark-theme=1\ngtk-icon-theme-name=Adwaita\ngtk-interface-color-scheme=2\ngtk-theme-name=Adwaita-dark\n", 132) = 132
[pid 28489] close(17)                   = 0
```

and a little past that:

```
[pid 28489] openat(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/gtk.css", O_RDONLY|O_CLOEXEC) = 17
[pid 28489] statx(17, "", AT_STATX_SYNC_AS_STAT|AT_EMPTY_PATH, STATX_TYPE, {stx_mask=STATX_TYPE|STATX_MODE|STATX_NLINK|STATX_UID|STATX_GID|STATX_MTIME|STATX_CTIME|STATX_INO|STATX_SIZE|STATX_BLOCKS|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=280, ...}) = 0
[pid 28489] futex(0x7f7b17526f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid 28489] futex(0x7f7b17526f78, FUTEX_WAKE_PRIVATE, 2147483647) = 0
[pid 28489] read(17, "/**\n * GTK 4 reads the theme configured by gtk-theme-name, but ignores it.\n * It does however respect user CSS, so import the theme from here.\n**/\n@import url(\"file:///nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css\");\n", 8192) = 280
[pid 28489] read(17, "", 8192)          = 0
[pid 28489] close(17)                   = 0
[pid 28489] openat(AT_FDCWD, "/nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```

That's an interesting message about GTK4 reading the theme configured by gtk-theme-name but ignoring it.  It seems to want to workaround the problem, but then immediately fails to find anything useful.  And looking in that path, that makes sense as nothing is there related to GTK4:

```
% ll /nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/
total 17K
1.0K dr-xr-xr-x 4 root root    5 Dec 31  1969 ./
1.0K dr-xr-xr-x 5 root root    5 Dec 31  1969 ../
9.0K dr-xr-xr-x 3 root root    8 Dec 31  1969 gtk-2.0/
1.0K dr-xr-xr-x 2 root root    3 Dec 31  1969 gtk-3.0/
5.0K -r--r--r-- 2 root root 2.9K Dec 31  1969 index.theme
```

The only successful attempts I see accessing any file with Adwaita-dark in the name are:

```
[pid 28489] newfstatat(AT_FDCWD, "/home/nipsy/.nix-profile/share/themes/Adwaita-dark", {st_mode=S_IFDIR|0555, st_size=5, ...}, 0) = 0

[pid 28489] newfstatat(AT_FDCWD, "/run/current-system/sw/share/themes/Adwaita-dark", {st_mode=S_IFDIR|0555, st_size=5, ...}, 0) = 0
```

But that's just the same path as before, so no GTK4 related stuff:

```
% ll /home/nipsy/.nix-profile/share/themes
1.0K lrwxrwxrwx 5 root root 80 Dec 31  1969 /home/nipsy/.nix-profile/share/themes -> /nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/

% ll /run/current-system/sw/share/themes/Adwaita-dark
1.0K lrwxrwxrwx 7 root root 93 Dec 31  1969 /run/current-system/sw/share/themes/Adwaita-dark -> /nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/
```

Further down I see subsequent attempts to on the same bad paths, and even see a successful lookup for a CSS override:

```
[pid 28489] openat(AT_FDCWD, "/nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 28489] statx(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/gtk.css", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFLNK|0777, stx_size=86, ...}) = 0
[pid 28489] statx(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/gtk.css", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_TYPE|STATX_MODE|STATX_NLINK|STATX_UID|STATX_GID|STATX_MTIME|STATX_CTIME|STATX_INO|STATX_SIZE|STATX_BLOCKS|STATX_BTIME|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=280, ...}) = 0
[pid 28489] readlink("/home/nipsy/.config/gtk-4.0/gtk.css", "/nix/store/knj2kixabyar016jc89h7bwgxq556bsi-home-manager-files/.config/gtk-4.0/gtk.css", 256) = 86
[pid 28489] openat(AT_FDCWD, "/nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
[pid 28489] statx(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/gtk.css", AT_STATX_SYNC_AS_STAT|AT_SYMLINK_NOFOLLOW|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_ALL|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFLNK|0777, stx_size=86, ...}) = 0
[pid 28489] statx(AT_FDCWD, "/home/nipsy/.config/gtk-4.0/gtk.css", AT_STATX_SYNC_AS_STAT|AT_NO_AUTOMOUNT, STATX_ALL, {stx_mask=STATX_TYPE|STATX_MODE|STATX_NLINK|STATX_UID|STATX_GID|STATX_MTIME|STATX_CTIME|STATX_INO|STATX_SIZE|STATX_BLOCKS|STATX_BTIME|STATX_MNT_ID, stx_attributes=0, stx_mode=S_IFREG|0444, stx_size=280, ...}) = 0
[pid 28489] readlink("/home/nipsy/.config/gtk-4.0/gtk.css", "/nix/store/knj2kixabyar016jc89h7bwgxq556bsi-home-manager-files/.config/gtk-4.0/gtk.css", 256) = 86
```

but oops:

```
% cat /home/nipsy/.config/gtk-4.0/gtk.css
/**
 * GTK 4 reads the theme configured by gtk-theme-name, but ignores it.
 * It does however respect user CSS, so import the theme from here.
**/
@import url("file:///nix/store/5k9679n2ja6rp2a59rp5m4rjljjdrvsq-gnome-themes-extra-3.28/share/themes/Adwaita-dark/gtk-4.0/gtk.css");
```

it's also trying to look for something that doesn't exist.

So it seems that gnome-themes-extra at its current version at least isn't really relevant in any sense for anything GTK4 related.  This seems like a real mess all around though, and I'm surprised it works at all for anyone.
