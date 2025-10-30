From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: osu-lazer-bin: stutters on KDE Plasma 6.5.0
Date: Thu, 30 Oct 2025 22:52:30 +0000
Message-ID: <457113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457113
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating from Plasma 6.4.5 to Plasma 6.5.0, I noticed that my osu! lazer is stuttering. The game is kind of unplayable.

No matter the combination of SDL (SDL2/SDL3 with environment variable OSU_SDL3=true) and renderer (OpenGL/Vulkan), the game stutters when playing a song. The Vulkan renderer is even glitching out with flickering, black frames whenever the stutters occur. Changing FPS limit also does not change anything. Switching from multithreaded rendering to singlethreaded rendering does not change anything. SDL has an environment variable called SDL_VIDEODRIVER. Setting it to "wayland" enables native Wayland support. This also does not change anything. Actually, this is my default and I have played with the wayland driver in the past.

The game does not stutter in song select or the main menu. Only when playing a song. It also does not stutter in window mode, only in borderless window and full-screen. The stutters do not occur when the song has an "idle" part, and you're not clicking any objects. So it could also be related to sound or keyboard/mouse/tablet input.

I ruled out updates of other programs that I use. I bisected the nixpkgs repo and built my NixOS installation against the individual commits while iterating through them. The first bad commit with stutters is https://github.com/NixOS/nixpkgs/commit/15729ec4e1b90abbcec33b75c68d35dd5b968453, which is the update from Plasma 6.4.5 to 6.5.0 in NixOS.

I am using an AMD Radeon RX 7900 XTX with mesa 25.2.5.

I have not tried osu on Arch, so I don't know whether this is NixOS specific or an upstream bug. But I have a friend who is using CachyOS on Nvidia, and he is not experiencing these stutters.

Here's a video of it. It's actually hard to see the lags on video, but you can clearly see the lag spikes in the "draw" section of the debug overlay occasionally.
https://youtu.be/ehJCY15L4ww

Can anyone reproduce this, or is this just my system? Would appreciate some feedback!

### Steps to reproduce

1. Open osu! lazer
2. Select and start a song
3. Play
4. Experience stutters when clicking circles/sliders

### Expected behaviour

No stutters when playing a song

### Screenshots

https://github.com/user-attachments/assets/a4659eb3-ebda-451d-b870-f5fcee26265c

### Additional context

Linux/KDE Plasma: Linux 6.17.2-zen, NixOS 25.11 (nixos-unstable, commit 08dacfca559e1d7da38f3cf05f1f45ee9bfd213c)
KDE Plasma Version: 6.5.0
KDE Frameworks Version: 6.19.0
Qt Version: 6.10.0
GPU: AMD Radeon RX 7900 XTX
Mesa: 25.2.5

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20251028.08dacfc`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `""`
 - nixpkgs: `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source`

### Notify maintainers

@gepbird @stepbrobd @Guanran928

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
GitHub: https://github.com/NixOS/nixpkgs/issues/457113
