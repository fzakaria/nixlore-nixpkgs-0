From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twinejs: init at 2.11.1
Date: Thu, 09 Apr 2026 00:18:24 +0000
Message-ID: <507480.c4210566792@nixpkgs.nixlore.dev>
In-Reply-To: <507480@nixpkgs.nixlore.dev>
References: <507480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507480#issuecomment-4210566792
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try [setting](https://www.electronjs.org/docs/latest/api/environment-variables#electron_trash-linux) `ELECTRON_TRASH=kioclient`?

That did it! Thanks.

```
Story library path initialized as /home/keenan/Documents/Twine/Stories
Backing up story library to /home/keenan/Documents/Twine/Backups
Backed up story library to /home/keenan/Documents/Twine/Backups/2026-4-8 19-9-50-74
[647231:0408/190950.150524:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[647231:0408/190950.150534:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
Error while loading user CSS, skipping: ENOENT: no such file or directory, open '/home/keenan/Documents/Twine/user.css'
[647231:0408/190950.212217:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:277] Unable to set image transfer function.
[647231:0408/190950.212227:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_manager.cc:195] Failed to populate image description for color space {primaries:BT709, transfer:SRGB, matrix:RGB, range:FULL}
[647231:0408/190950.212234:ERROR:ui/ozone/platform/wayland/host/wayland_wp_color_management_surface.cc:64] Failed to get image description for color space.
Trashing /home/keenan/Documents/Twine/Stories/Untitled Story.html
Successfully trashed /home/keenan/Documents/Twine/Stories/Untitled Story.html
No pending story saves to flush
Cleaning scratch directory
(node:647231) UnhandledPromiseRejectionWarning: Error: ENOENT: no such file or directory, scandir '/home/keenan/Documents/Twine/Scratch'
(node:647231) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). To terminate the node process on unhandled promise rejection, use the CLI flag `--unhandled-rejections=strict` (see https://nodejs.org/api/cli.html#cli_unhandled_rejections_mode). (rejection id: 1
```

Only thing I see now is it's using the default Wayland icon instead of the app icon, even happening launching without the wrapper. Might be a me issue. Also, there's probably going to be a collision with the other [Twine](https://search.nixos.org/packages?channel=unstable&query=twine&show=twine). Looks like the flatpak has a [wrapper](https://github.com/flathub/org.twinery.Twine/blob/f1797ae17dedf36c6f788e133272fe378ea5ef3a/org.twinery.Twine.yaml#L47), while the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=twinejs-standalone#n37) has capitalized `Twine`. I'm fine with keeping it as `twine`, but there's probably going to be a user out there that'll have both installed.
