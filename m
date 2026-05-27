From: "shibahex" <shibahex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] partydeck: init at 0.8.6
Date: Wed, 27 May 2026 19:29:26 +0000
Message-ID: <522351.c4557980597@nixpkgs.nixlore.dev>
In-Reply-To: <522351@nixpkgs.nixlore.dev>
References: <522351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522351#issuecomment-4557980597
X-GitHub-Login: shibahex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes im one of the users from the reddit comments, I would love for this program to work, this package got the GUI running and kbm support working. but I couldn't get a game to launch on my setup.

```bash
bwrap: Can't find source path /nix/store/pqgfqs7p6mx3krv795cjzm0mqs98m1p6-partydeck-0.8.6/share/partydeck/goldberg/linux32: No such file or directory
```
got that if i enabled `emulate steam client` 

also got 
```bash
bwrap: execvp /home/shiba/.steam/bin32/steam-runtime/run.sh: No such file or directory
```
when the directory to run.sh is valid. Not sure why all this is happening.

building from another [package](https://discourse.nixos.org/t/help-running-partydeck-on-nixos/69344/6) without setting the executable path, tried executing game twice.
```bash
bwrap: execvp /home/shiba/.local/share/partydeck/tmp/game-0/: Permission denied
[gamescope-kbm] [Info]  launch: Primary child shut down!
terminate called without an active exception
(EE) failed to read Wayland events: Broken pipe
/home/shiba/.local/share/partydeck/tmp/game-0 is a mountpoint
umount: /home/shiba/.local/share/partydeck/tmp/game-0: must be superuser to unmount.
[partydeck] Error removing tmp directory: Unmounting /home/shiba/.local/share/partydeck/tmp/game-0 failed
Failed removing tmp directory
=============================
Unmounting /home/shiba/.local/share/partydeck/tmp/game-0 failed

[partydeck] Instances:
[partydeck] Creating profile .Ghost
[partydeck] Profile created successfully
[partydeck] Creating game save Left 4 Dead 2 for .Ghost
[partydeck] Profile save data created successfully
[partydeck] - Profile: .Ghost, Monitor: 0, Resolution: 3840x2160
/nix/store/aajszr3grpi53rdl1n9gljalal44yfn8-fuse-3.17.4-bin/bin/fusermount3: failed to access mountpoint /home/shiba/.local/share/partydeck/tmp/game-0: Permission denied
fuse-overlayfs: cannot mount: Operation not permitted
[partydeck] Error mounting game directories: fuse-overlayfs mount failed.
Failed mounting game directories
================================
fuse-overlayfs mount failed.
```
im on btrfs so Idk if that has anything to do with this.

It does seem like for the _kasiel user got games to launch, so doesn't have the issues im having on my machine.

EDIT: So the launcher runs sucessfully for glxgears so it can launch apps, no luck with steam native games like cs source. Although when I try proton games I get ["Operation Timed Out.](https://github.com/partydeck/partydeck/issues/182)" so really could be a config and user issue from me. I do think the `bwrap: Can't find source path /nix/store/pqgfqs7p6mx3krv795cjzm0mqs98m1p6-partydeck-0.8.6/share/partydeck/goldberg/linux32: No such file or directory` when using `emulate steam client` is a problem for this package
