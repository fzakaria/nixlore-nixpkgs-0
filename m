From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vlc: Looping stalls on videos in unfocused windows after upgrade to 26.11
Date: Thu, 10 Dec 2026 04:30:46 +0000
Message-ID: <600151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/600151
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210043046.MV-v_eKnb0bWP5BclrKDq-f_j9Z7Y44_yA9uO1ZAYqA@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

When playing a video on repeat, looping stalls if that video is in an out-of-focus workspace.
Sometimes it loops, sometimes it loops after stalling for a while, and sometimes it doesn't loop at all until the window is back in focus.

Reproduced it consistently with videos that are in an unfocused tab in an unfocused workspace.
When the video is in an unfocused workspace but not in a hidden tab it's more inconsistent, sometimes it does loop back ¯\_(ツ)_/¯

- Wayland compositor: [Sway](https://github.com/swaywm/sway) (manual tiling, in case it's relevant)

- When using `vlc -v video.mkv`, VLC shows a constant stream of errors when the video is out of focus:
 `main video output warning: picture is too late to be displayed (missing X ms)`
  `X` being an ever increasing number. The stream of errors continues with the number increasing even at the end of the video (maybe it's what's preventing the looping?)

- Workaround:
  When using `vblank_mode=0 vlc -v video.mkv`, the stream of errors doesn't show up, and looping doesn't stall.

I think this started happening after updating to 26.11 a few days ago.

There hasn't been a change in the main Sway package, which is why I'm reporting the issue here, assuming it's something video related
```
~> nvd diff /nix/var/nix/profiles/system-114-link /nix/var/nix/profiles/system-118-link | lines | where $it =~ '(?i)sway|wlroots|mesa|vlc|wayland'
╭───────────────────┬──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╮
│                 0 │ [U*]  #426  mesa                                                           26.1.8 x2 -> 26.3.1 x2                                                                                            │
│                 1 │ [C.]  #427  mesa-libgbm                                                    26.0.3 x2, 26.1.3 x2 -> 26.1.3 x4                                                                                 │
│                 2 │ [C.]  #592  qtwayland                                                      5.15.19, 5.15.19-bin, 5.15.19-dev, 6.11.3 -> 5.15.19, 5.15.19-bin, 5.15.19-dev, 6.12.1                            │
│                 3 │ [U*]  #657  swayidle                                                       1.9.0 -> 1.9.1                                                                                                    │
│                 4 │ [U*]  #658  swayimg                                                        4.7 -> 5.7                                                                                                        │
│                 5 │ [U*]  #659  swaylock                                                       1.8.5 -> 1.8.6                                                                                                    │
│                 6 │ [C*]  #701  vlc                                                            3.0.24 -> 3.0.24, 3.0.24-doc, 3.0.24-man                                                                          │
│                 7 │ [C.]  #723  wayland                                                        1.25.0 x2, 1.25.0-dev x2, 1.25.0-man, 1.26.0 x2, 1.26.0-dev -> 1.26.0 x4, 1.26.0-dev x3, 1.26.0-man               │
│                 8 │ [C.]  #724  wayland-protocols                                              1.48 x2, 1.50 -> 1.50 x3                                                                                          │
│                 9 │ [C.]  #725  wayland-scanner                                                1.25.0, 1.26.0 -> 1.26.0 x2                                                                                       │
│                10 │ [R.]  #302  swaylock.pam                                           <none>                                                                                                                    │
╰───────────────────┴──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────╯
```
(Swaylock and Swayidle are installed but not active so it can't be them, and Swayimg is just an image viewer)

### Steps to reproduce

1. In Sway, go to a workspace with tabbed windows.
2. Open a (tabbed) terminal
3. Launch VLC from it with `vlc -v video.mkv`. It will open in a new tab.
4. Switch back to the terminal tab and watch the error messages.
5. Wait for the video to finish and loop, it doesn't.

### Minimal reproducer
```nix

```
### Expected behaviour

Looped video still loop when out of focus.

### Screenshots

_No response_

### Relevant log output
```console
~> vlc -v 002.mkv
VLC media player 3.0.24 Vetinari (revision 3.0.24)
[00005b0bb3ee76b0] main libvlc: Running vlc with the default interface. Use 'cvlc' to use vlc without interface.
[000077d5d0013080] gl gl: Initialized libplacebo v5.264.1 (API v264)
[00005b0bb3faf5c0] pulse audio output warning: starting late (-9275 us)
[00005b0bb3faf5c0] main audio output warning: playback too late (62325): up-sampling
[00005b0bb3faf5c0] main audio output warning: timing screwed (drift: 157838 us): stopping resampling
[00005b0bb3faf5c0] main audio output warning: playback too late (157818): up-sampling
[00005b0bb3faf5c0] main audio output warning: playback way too late (180155): flushing buffers
[00005b0bb3faf5c0] main audio output warning: playback way too early (-515577): playing silence
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 933 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 900 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 867 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 833 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 800 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 766 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 733 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 700 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 666 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 633 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 1600 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 1566 ms)
[000077d5b8004cb0] main video output warning: picture is too late to be displayed (missing 1533 ms)
# and so on ad infinitam
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.7, NixOS, 26.11 (Zokor), 26.11.1344.c8885d2a398f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos-26.11, nixos-unstable"`
 - nixpkgs: `/nix/store/36qnps4w5hda2ygvfj3dira6z43yrbd7-nixos-26.11/nixos`

### Notify maintainers

@nick-linux8

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/600151
