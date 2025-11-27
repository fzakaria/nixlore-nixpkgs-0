From: "binli" <binli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flowblade: 'GdkWaylandWindow' object has no attribute 'get_xid'
Date: Thu, 27 Nov 2025 13:15:55 +0000
Message-ID: <465601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465601
X-GitHub-Login: binli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After install flowblade, it could not be used because wayland is not support yet.
From https://github.com/jliljebl/flowblade/issues/329 , it will need some environment variants to fix this issue.

`GDK_BACKEND=x11 SDL_VIDEODRIVER=x11 flowblade`

### Steps to reproduce

$ nix-shell -p flowblade
$ flowblade

### Expected behaviour

The flowblade could work

### Screenshots

_No response_

### Relevant log output

```console
Traceback (most recent call last):
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/app.py", line 450, in _create_sdl_2_consumer
    launch_player()
    ~~~~~~~~~~~~~^^
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/app.py", line 587, in launch_player
    editorstate.player.set_sdl_xwindow(gui.tline_display)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/mltplayer.py", line 122, in set_sdl_xwindow
    self.window_xid = widget.get_window().get_xid()
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'GdkWaylandWindow' object has no attribute 'get_xid'. Did you mean: 'get_width'?
Autosave started...
Saving project...
GPU test results {'NVENC H.264 High Profile / .mp4': 0, 'NVENC HEVC / .mp4': 0, 'NVENC HEVC HDR / .mp4': 0, 'VAAPI H.264 / .mp4': -11}
Nothing changed since last save.
Exiting app...
Traceback (most recent call last):
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/app.py", line 1158, in _app_destroy
    editorstate.player.shutdown() # has ticker thread and player threads running
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/mltplayer.py", line 418, in shutdown
    self.stop_ticker()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/80x7kp9vsmp0wr4668arim0jbaj42xi7-flowblade-2.22.1.1/flowblade/Flowblade/mltplayer.py", line 429, in stop_ticker
    self.ticker.destroy_ticker()
    ^^^^^^^^^^^
AttributeError: 'Player' object has no attribute 'ticker'
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`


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
GitHub: https://github.com/NixOS/nixpkgs/issues/465601
